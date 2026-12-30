#!/usr/bin/env python3
"""Exact-unit evidence audit for Motor Vehicle Weight Tax Order art.5(1)."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq

LAW_ID = "346CO0000000275"
REVISION = "346CO0000000275_20230101_504CO0000000195"
UID = "NORM|e793442266061792ae29f7d03fc7f6faf2411db2a225e54af596fd94ca5d2c95"
RAW = "data/raw/346CO0000000275_20230101_504CO0000000195.law.json"
SHA = "6524c51f4b415cae58173ba03786579f38754245b8abcaa38c754c7b395e1c26"
SOURCE_PATH = ("LawBody[2]/MainProvision/MainProvision[4]/Article:5/Article#5/"
               "Paragraph#1/ParagraphSentence/Sentence#1")
EXACT = "引自動車にあつてはその自動車検査証に記録される車両総重量から第五輪荷重を控除し"


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    raw_bytes = (REPO / RAW).read_bytes()
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    impl = (REPO / "JapanTaxLaw/FifthWheelGrossWeight.lean").read_text(encoding="utf-8")
    spec = (REPO / "JapanTaxLaw/FifthWheelGrossWeightSpec.lean").read_text(encoding="utf-8")
    tests = (REPO / "JapanTaxLaw/FifthWheelGrossWeightTests.lean").read_text(encoding="utf-8")
    doc = (REPO / "docs/UNIT_FIFTH_WHEEL_GROSS_WEIGHT_5.md").read_text(encoding="utf-8")
    pin = json.loads((REPO / "data/TRANSCRIPTION_PINS/FifthWheelGrossWeightExactUnit.json").read_text(encoding="utf-8"))
    return [
        ("current enforced revision and correct law title", len(laws) == 1 and current.get("law_title") == "自動車重量税法施行令" and current.get("law_revision_id") == REVISION and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot SHA-256 matches", hashlib.sha256(raw_bytes).hexdigest() == SHA),
        ("exact normative id, path and sentence match", len(units) == 1 and units[0].get("source_path") == SOURCE_PATH and units[0].get("text") == EXACT),
        ("pin binds this exact unit", pin.get("normative_id") == UID and pin.get("source_path") == SOURCE_PATH and pin.get("source_text") == EXACT and pin.get("source_sha256") == SHA),
        ("implementation preserves signed subtraction without a floor", "Int.ofNat recorded - Int.ofNat fifthWheel + Int.ofNat towing" in impl and "Nat subtraction" not in impl),
        ("independent spec and bridge exist", "specGrossWeight" in spec and "agreeGrossWeight" in spec),
        ("kernel tests exercise signed and valid-weight boundaries", all(s in tests for s in ("grossWeight 10000 3000 2000 = 9000", "grossWeight 10000 12000 1000 = -1000", "nonnegative_of_fifthWheel_le_recorded"))),
        ("unit document gives the correct law and pending review", "自動車重量税法施行令" in doc and "LEGAL_REVIEW_PENDING" in doc and UID in doc),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, passed in checks:
        print(("PASS " if passed else "FAIL ") + label)
    raise SystemExit(0 if all(passed for _, passed in checks) else 1)
