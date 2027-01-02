#!/usr/bin/env python3
"""Exact-source and bounded-scope audit for local volatile oil tax order Art. 1."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW = "330CO0000000151"
REV = "330CO0000000151_20241001_506CO0000000148"
UID = "NORM|7942c08d62c556f192f744b38307495b496fd52e26576d0012482fbf358c16f3"
RAW = f"data/raw/{REV}.law.json"
SHA = "049901e88a84c4cc8340ebaa5a3f4b2e834e22df8fd5ca69fbb53a26d2acaca0"
PATH = "LawBody[7]/SupplProvision/SupplProvision[1]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1"
TEXT = "この政令は、国税通則法の施行等に伴う関係法令の整備等に関する法律（以下「整備法」という。）の施行の日から施行する。"
PIN = "data/TRANSCRIPTION_PINS/LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDate.json"
MODULE = "LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDate"
REVIEW = "docs/adversarial/reviews-local-volatile-oil-tax-order-supplementary-art1-effective-date.md"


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
    if len(children) <= 7:
        return ""
    supplementary = children[7]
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
        ("queue binds normative id, exact path/text, CONDITION kind, and resolved conditions",
         len(units) == 1 and units[0].get("source_path") == PATH
         and units[0].get("text") == TEXT and units[0].get("kind") == "CONDITION"
         and not units[0].get("unhandled_conditions")),
        ("pin binds law, revision, enforcement date, source hash and exact sentence",
         pin.get("normative_id") == UID and pin.get("law_id") == LAW
         and pin.get("revision") == REV and pin.get("enforcement_date") == "2024-10-01"
         and pin.get("source_sha256") == SHA and pin.get("source_path") == PATH
         and pin.get("source_text") == TEXT),
        ("implementation equates order commencement with the caller-supplied Act date",
         TEXT in impl and "def orderCommencementDate" in impl
         and ":=\n  adjustmentActDate" in impl),
        ("spec independently matches and preserves the external date input",
         "def specOrderCommencementDate" in spec and "match referencedActDate with" in spec
         and LAW in spec and REV in spec and TEXT in spec
         and "orderCommencementDate" not in spec),
        ("tests exercise exact, empty, arbitrary, and spec-correspondence cases",
         all(x in tests for x in ("implementation_agrees_with_spec",
             'orderCommencementDate "1959-04-01"', 'orderCommencementDate "1962-04-02"',
             'orderCommencementDate ""', "(day : ReferencedActEffectiveDate)"))),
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
