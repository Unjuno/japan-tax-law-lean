#!/usr/bin/env python3
"""Exact-source and bounded-model audit for 酒税法附則1条1項."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW = "328AC0000000007"
REV = "328AC0000000007_20250601_504AC0000000068"
UID = "NORM|057c601cfdf33257bae52e2d98073671a7f6162d8e56c64fe34a1626029fc7c9"
RAW = "data/raw/328AC0000000007_20250601_504AC0000000068.law.json"
SHA = "0ef7ec85253d46a1c0fb505342fbf16e0b5a10b18fa0911766211b4ad1695699"
PIN = "data/TRANSCRIPTION_PINS/LiquorActSupplArt1DelegatedEnforcement6M.lean.json"
MODULE = "LiquorActSupplArt1DelegatedEnforcement6M"
SOURCE_PATH = (
    "LawBody[35]/SupplProvision/SupplProvision[1]/Article:1/Article#1/"
    "Paragraph#1/ParagraphSentence/Sentence#1"
)


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text())
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW]
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [unit for unit in tq.build_tasks({"laws": laws})
             if unit.get("normative_id") == UID]
    raw = json.loads((REPO / RAW).read_text())
    body = raw["law_full_text"]["children"][1]
    amendment_supplement = body["children"][35]
    article_node = amendment_supplement["children"][1]
    paragraph_node = article_node["children"][2]
    exact_raw_text = paragraph_node["children"][1]["children"][0]["children"][0]
    pin = json.loads((REPO / PIN).read_text())
    text = pin.get("source_text", "")
    impl = (REPO / f"JapanTaxLaw/{MODULE}.lean").read_text()
    spec = (REPO / f"JapanTaxLaw/{MODULE}Spec.lean").read_text()
    tests = (REPO / f"JapanTaxLaw/{MODULE}Tests.lean").read_text()
    review = (REPO / "docs/adversarial/reviews-liquor-act-suppl-art1-delegated-enforcement-6m.md").read_text()
    unit_doc = (REPO / "docs/UNIT_LIQUOR_ACT_SUPPL_ART1_DELEGATED_ENFORCEMENT_6M.md").read_text()
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text()
    return [
        ("inventory has the current enforced revision",
         len(laws) == 1 and current.get("law_revision_id") == REV
         and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot SHA-256 matches", hashlib.sha256((REPO / RAW).read_bytes()).hexdigest() == SHA),
        ("raw source coordinate resolves to the exact sentence", exact_raw_text == text
         and amendment_supplement.get("attr", {}).get("AmendLawNum") == "平成一六年一二月三日法律第一五四号"
         and article_node.get("attr", {}).get("Num") == "1"),
        ("queue unit matches exact source path/text/kind", len(units) == 1
         and units[0].get("source_path") == SOURCE_PATH
         and units[0].get("text") == text
         and units[0].get("kind") == "DELEGATION"),
        ("pin binds exact id, coordinates, and source text",
         pin.get("normative_id") == UID and pin.get("source_sha256") == SHA
         and pin.get("source_path") == SOURCE_PATH and pin.get("article") == "1"
         and pin.get("paragraph") == "1" and len(text) == 57
         and "六月を超えない範囲内" in text and "政令で定める日" in text),
        ("implementation models designation and inclusive six-month cap",
         "def windowMonths" in impl and "def commencementPermitted" in impl
         and "appointedByCabinetOrder" in impl and "elapsedMonths <= windowMonths" in impl),
        ("independent spec is separate and does not import implementation",
         "def specWindowMonths" in spec and "def specCommencementPermitted" in spec
         and f"import JapanTaxLaw.{MODULE}\n" not in spec),
        ("tests cover lower, exact upper, over-cap, and absent delegation",
         all(token in tests for token in ("commencementPermitted true 0",
             "commencementPermitted true 6", "commencementPermitted true 7",
             "commencementPermitted false 5", "implementation_agrees_with_spec"))),
        ("module-specific H/T/D/C/U review is present and legal review pending",
         f"### {MODULE}.lean" in review
         and all(f"{axis}（" in review for axis in "HTDCU")
         and "LEGAL_REVIEW_PENDING" in review),
        ("unit document records scope boundary and pending legal review",
         "caller-established" in unit_doc and "LEGAL_REVIEW_PENDING" in unit_doc),
        ("exact normative id and source sentence are registered in transcription audit",
         "酒税の保全及び酒類業組合等に関する法律 附則1条1項 exact queue unit" in trans
         and text in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
