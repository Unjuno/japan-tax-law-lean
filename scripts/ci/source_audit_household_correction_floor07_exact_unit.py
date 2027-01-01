#!/usr/bin/env python3
"""Exact queue-unit audit for Aviation Fuel Grant Order art.4(8)."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq

LAW_ID = "347M50000008026"
REVISION = "347M50000008026_20250905_507M60000008091"
UID = "NORM|c78b1ab22b7946ae4fcb0b9f3575d0381b3db92a10218bc0d2116d4ca73fc8ce"
RAW = "data/raw/347M50000008026_20250905_507M60000008091.law.json"
SHA = "7304e9a98c078d84b5ca2468a5e9932313ffe49e0bf90b40a75371822418b75c"
SOURCE_PATH = ("LawBody[2]/MainProvision/MainProvision[3]/Article:4/Article#4/"
               "Paragraph#8/ParagraphSentence/Sentence#1")
EXACT = "前二項の規定により補正された世帯数（以下この項において「補正世帯数」という。）が、第六項からこの項までの規定により補正された前年度の世帯数に〇・七を乗じて得た数に満たず、かつ、当該前年度の世帯数から当該補正世帯数を控除して得た数が千を超える場合には、当該補正世帯数は、当該前年度の世帯数に〇・七を乗じて得た数とするものとする。"


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    raw_bytes = (REPO / RAW).read_bytes()
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    impl = (REPO / "JapanTaxLaw/HouseholdCorrectionFloor07.lean").read_text(encoding="utf-8")
    spec = (REPO / "JapanTaxLaw/HouseholdCorrectionFloor07Spec.lean").read_text(encoding="utf-8")
    tests = (REPO / "JapanTaxLaw/HouseholdCorrectionFloor07Tests.lean").read_text(encoding="utf-8")
    doc = (REPO / "docs/UNIT_HOUSEHOLD_CORRECTION_FLOOR07_4.md").read_text(encoding="utf-8")
    pin = json.loads((REPO / "data/TRANSCRIPTION_PINS/HouseholdCorrectionFloor07ExactUnit.json").read_text(encoding="utf-8"))
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text(encoding="utf-8")
    return [
        ("current enforced revision and law title match", len(laws) == 1 and current.get("law_title") == "航空機燃料譲与税法施行規則" and current.get("law_revision_id") == REVISION and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot SHA-256 matches", hashlib.sha256(raw_bytes).hexdigest() == SHA),
        ("exact queue unit id, path, kind and sentence match", len(units) == 1 and units[0].get("source_path") == SOURCE_PATH and units[0].get("text") == EXACT and units[0].get("kind") == "CONDITION" and units[0].get("decomposed") is True),
        ("pin binds exact full paragraph sentence", pin.get("normative_id") == UID and pin.get("source_path") == SOURCE_PATH and pin.get("source_text") == EXACT and pin.get("source_sha256") == SHA),
        ("implementation models strict 0.7 floor and strict 1000 gap", "scale * corrected < scaledFloor prev" in impl and "gapThreshold < prev - corrected" in impl and "if correctionApplies corrected prev then scaledFloor prev else scaledCurrent corrected" in impl),
        ("independent specification and universal bridge exist", "specCorrected" in spec and "agreeCorrected" in spec),
        ("kernel examples cover strict boundary cases", all(s in tests for s in ("gapExceeds 0 1000", "gapExceeds 0 1001", "belowFloor 700 1000", "correctedScaled 100 2000 = 14000"))),
        ("unit document records exact unit and pending legal review", UID in doc and "LEGAL_REVIEW_PENDING" in doc and EXACT in doc),
        ("full queued sentence is registered for transcription audit", "HouseholdCorrectionFloor07 exact queue unit" in trans and EXACT in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, passed in checks:
        print(("PASS " if passed else "FAIL ") + label)
    raise SystemExit(0 if all(passed for _, passed in checks) else 1)
