#!/usr/bin/env python3
"""Exact-source and bounded-scope audit for supplementary Article 1(1)."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW = "329AC0000000112"
REV = "329AC0000000112_20250601_504AC0000000068"
UID = "NORM|0b71447dd03ccf59012ce514e36d8e478db1f00a08cec142129933a898bc041c"
RAW = f"data/raw/{REV}.law.json"
SHA = "e9fdb7f3e8e12c43d255f747e2533f5374b31454e03efd513bfe1f4c12d35943"
PATH = "LawBody[9]/SupplProvision/SupplProvision[1]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#2"
TEXT = "ただし、次に掲げる改正規定は、関税法等の一部を改正する法律（昭和四十一年法律第三十六号）附則第一項に規定する政令で定める日（以下「指定日」という。）から施行する。"
PIN = "data/TRANSCRIPTION_PINS/CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate.json"
MODULE = "CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate"
REVIEW = "docs/adversarial/reviews-customs-law-temporary-special-act-supplementary-art1-purpose-date.md"


def node_text(node):
    if isinstance(node, str):
        return node
    if isinstance(node, list):
        return "".join(node_text(x) for x in node)
    if isinstance(node, dict):
        return "".join(node_text(x) for x in node.get("children", []))
    return ""


def exact_target(raw):
    roots = [n for n in raw["law_full_text"].get("children", [])
             if isinstance(n, dict) and n.get("tag") == "LawBody"]
    if len(roots) != 1:
        return ""
    law_body = roots[0]
    children = law_body.get("children", [])
    if len(children) <= 9:
        return ""
    supplementary = children[9]
    if not isinstance(supplementary, dict) or supplementary.get("tag") != "SupplProvision":
        return ""
    supp_children = supplementary.get("children", [])
    if len(supp_children) <= 1:
        return ""
    article = supp_children[1]
    if not isinstance(article, dict) or article.get("tag") != "Article" or article.get("attr", {}).get("Num") != "1":
        return ""
    paragraphs = [n for n in article.get("children", [])
                  if isinstance(n, dict) and n.get("tag") == "Paragraph"
                  and n.get("attr", {}).get("Num") == "1"]
    if len(paragraphs) != 1:
        return ""
    sentence_groups = [n for n in paragraphs[0].get("children", [])
                       if isinstance(n, dict) and n.get("tag") == "ParagraphSentence"]
    if len(sentence_groups) != 1:
        return ""
    sentences = [n for n in sentence_groups[0].get("children", [])
                 if isinstance(n, dict) and n.get("tag") == "Sentence"
                 and n.get("attr", {}).get("Num") == "2"]
    return node_text(sentences[0]) if len(sentences) == 1 else ""


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW]
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    pin = json.loads((REPO / PIN).read_text(encoding="utf-8"))
    raw_bytes = (REPO / RAW).read_bytes()
    raw = json.loads(raw_bytes)
    impl = (REPO / f"JapanTaxLaw/{MODULE}.lean").read_text(encoding="utf-8")
    spec = (REPO / f"JapanTaxLaw/{MODULE}Spec.lean").read_text(encoding="utf-8")
    tests = (REPO / f"JapanTaxLaw/{MODULE}Tests.lean").read_text(encoding="utf-8")
    review = (REPO / REVIEW).read_text(encoding="utf-8")
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text(encoding="utf-8")
    return [
        ("INVENTORY names the current enforced revision",
         len(laws) == 1 and current.get("law_revision_id") == REV
         and current.get("current_revision_status") == "CurrentEnforced"),
        ("pinned raw snapshot digest matches",
         hashlib.sha256(raw_bytes).hexdigest() == SHA
         and laws[0].get("raw_snapshot", {}).get("source_sha256", "").lower() == SHA),
        ("exact nested supplementary Article 1(1) sentence is located",
         exact_target(raw) == TEXT),
        ("queue binds normative id, exact path/text, exception kind, and resolved conditions",
         len(units) == 1 and units[0].get("source_path") == PATH
         and units[0].get("text") == TEXT and units[0].get("kind") == "EXCEPTION"
         and not units[0].get("unhandled_conditions")),
        ("pin binds law, revision, enforcement date, source hash and exact sentence",
         pin.get("normative_id") == UID and pin.get("law_id") == LAW
         and pin.get("revision") == REV and pin.get("enforcement_date") == "2025-06-01"
         and pin.get("source_sha256") == SHA and pin.get("source_path") == PATH
         and pin.get("source_text") == TEXT),
        ("implementation records exact sentence and treats date and list membership as inputs",
         TEXT in impl and "DesignatedDateToken := String" in impl
         and "listedAmendment" in impl and "designatedDate" in impl),
        ("spec uses an independent pattern match and leaves caller facts external",
         "def specAssignedCommencementDate" in spec
         and "match isEnumerated with" in spec
         and LAW in spec and REV in spec and TEXT in spec
         and "clauseAssignedCommencementDate" not in spec),
        ("tests cover both membership branches and correspondence",
         all(x in tests for x in ("implementation_agrees_with_spec",
             "clauseAssignedCommencementDate true", "clauseAssignedCommencementDate false",
             "delegated-date-A", "delegated-date-B"))),
        ("H/T/D/C/U and legal-review boundary are recorded",
         all(f"**{x}**" in review for x in "HTDCU")
         and "LEGAL_REVIEW_PENDING" in review and "not an independent" in review),
        ("exact unit is registered in transcription audit",
         UID in trans and f"{MODULE} exact queue unit" in trans and TEXT in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
