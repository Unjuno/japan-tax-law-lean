#!/usr/bin/env python3
"""Exact-source and bounded-scope audit for the customs benefit order supplement."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW = "330CO0000000237"
REV = "330CO0000000237_20250401_507CO0000000141"
UID = "NORM|b804138c07d771c36e12c04849408d5fc0d3d436d02b215a07fe0427eecfbc41"
RAW = f"data/raw/{REV}.law.json"
SHA = "b582b596fad9182c060271fc8119325b3828bf6cdd9435141b07a5fcbd163ed3"
PATH = "LawBody[66]/SupplProvision/SupplProvision[1]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1"
TEXT = "この政令は、関税定率法等の一部を改正する法律（平成六年法律第百十八号。以下「改正法」という。）の施行の日（次条において「施行日」という。）から施行する。"
PIN = "data/TRANSCRIPTION_PINS/CustomsBenefitOrderSupplementaryArt1EffectiveDate.json"
MODULE = "CustomsBenefitOrderSupplementaryArt1EffectiveDate"
REVIEW = "docs/adversarial/reviews-customs-benefit-order-supplementary-art1-effective-date.md"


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
    children = roots[0].get("children", [])
    if len(children) <= 66:
        return ""
    supplementary = children[66]
    if not isinstance(supplementary, dict) or supplementary.get("tag") != "SupplProvision":
        return ""
    provisions = [n for n in supplementary.get("children", [])
                  if isinstance(n, dict) and n.get("tag") == "Article"
                  and n.get("attr", {}).get("Num") == "1"]
    if len(provisions) != 1:
        return ""
    paragraphs = [n for n in provisions[0].get("children", [])
                  if isinstance(n, dict) and n.get("tag") == "Paragraph"
                  and n.get("attr", {}).get("Num") == "1"]
    if len(paragraphs) != 1:
        return ""
    groups = [n for n in paragraphs[0].get("children", [])
              if isinstance(n, dict) and n.get("tag") == "ParagraphSentence"]
    if len(groups) != 1:
        return ""
    sentences = [n for n in groups[0].get("children", [])
                 if isinstance(n, dict) and n.get("tag") == "Sentence"
                 and n.get("attr", {}).get("Num") == "1"]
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
        ("exact historical supplementary Article 1 sentence is located",
         exact_target(raw) == TEXT),
        ("queue binds normative id, exact path/text, REFERENCE kind, and resolved conditions",
         len(units) == 1 and units[0].get("source_path") == PATH
         and units[0].get("text") == TEXT and units[0].get("kind") == "REFERENCE"
         and not units[0].get("unhandled_conditions")),
        ("pin binds law, revision, enforcement date, source hash and exact sentence",
         pin.get("normative_id") == UID and pin.get("law_id") == LAW
         and pin.get("revision") == REV and pin.get("enforcement_date") == "2025-04-01"
         and pin.get("source_sha256") == SHA and pin.get("source_path") == PATH
         and pin.get("source_text") == TEXT),
        ("implementation equates order commencement with the caller-supplied Act date",
         TEXT in impl and "def benefitOrderCommencementDate" in impl
         and ":=\n  amendmentActDate" in impl),
        ("spec independently matches and preserves the external date input",
         "def specBenefitOrderCommencementDate" in spec and "match amendingActDate with" in spec
         and LAW in spec and REV in spec and TEXT in spec
         and "benefitOrderCommencementDate" not in spec),
        ("tests exercise exact, empty, arbitrary, and spec-correspondence cases",
         all(x in tests for x in ("implementation_agrees_with_spec",
             'benefitOrderCommencementDate "amendment-date-alpha"', 'benefitOrderCommencementDate "amendment-date-omega"',
             'benefitOrderCommencementDate ""', "(day : AmendmentActEffectiveDate)"))),
        ("H/T/D/C/U and legal-review boundary are recorded",
         all(f"## {x} " in review for x in "HTDCU")
         and "LEGAL_REVIEW_PENDING" in review and "not an independent" in review),
        ("exact unit is registered in transcription audit",
         UID in trans and f"{MODULE} exact queue unit" in trans and TEXT in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
