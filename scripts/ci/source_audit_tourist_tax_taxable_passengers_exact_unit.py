#!/usr/bin/env python3
"""Exact-unit evidence audit for International Tourist Tax Order art.3(2)ホ."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq

LAW_ID = "430M60000040039"
REVISION = "430M60000040039_20250401_507M60000040024"
UID = "NORM|34bd66166b34b6d6ba97e710713076e6b7243403e825e0b225aea557350ea37d"
RAW = "data/raw/430M60000040039_20250401_507M60000040024.law.json"
SHA = "16d0239a243ed9077196bde67a0a19b77bd4c54863071b02845a9de1dc0f48b8"
SOURCE_PATH = ("LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/"
               "Paragraph#1/Item#2/Subitem1#5/Subitem1Sentence/Sentence#1")
EXACT = "イに掲げる数からロからニまでに掲げる数の合計数を控除した数"


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    raw_bytes = (REPO / RAW).read_bytes()
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    impl = (REPO / "JapanTaxLaw/TouristTaxTaxablePassengers.lean").read_text(encoding="utf-8")
    spec = (REPO / "JapanTaxLaw/TouristTaxTaxablePassengersSpec.lean").read_text(encoding="utf-8")
    tests = (REPO / "JapanTaxLaw/TouristTaxTaxablePassengersTests.lean").read_text(encoding="utf-8")
    doc = (REPO / "docs/UNIT_TOURIST_TAX_TAXABLE_PASSENGERS_3.md").read_text(encoding="utf-8")
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text(encoding="utf-8")
    return [
        ("current enforced revision matches", len(laws) == 1 and current.get("law_revision_id") == REVISION and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot SHA-256 matches", hashlib.sha256(raw_bytes).hexdigest() == SHA),
        ("exact normative id, path and sentence match", len(units) == 1 and units[0].get("source_path") == SOURCE_PATH and units[0].get("text") == EXACT),
        ("implementation preserves signed statutory difference without an unstated floor", "def taxablePassengers (i ro ha ni : Nat) : Int" in impl and "Int.ofNat i - Int.ofNat ro - Int.ofNat ha - Int.ofNat ni" in impl),
        ("independent spec and bridge exist", "specTaxablePassengers" in spec and "agreeTaxablePassengers" in spec),
        ("kernel tests cover exact, zero, and inconsistent-count boundaries", all(s in tests for s in ("taxablePassengers 100 10 20 30 = 40", "taxablePassengers 100 40 30 30 = 0", "taxablePassengers 100 50 30 30 = -10"))),
        ("unit doc records exact unit and legal-review boundary", UID in doc and "LEGAL_REVIEW_PENDING" in doc),
        ("exact subitem text is separately registered", "TouristTaxTaxablePassengers.lean" in trans and EXACT in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, passed in checks:
        print(("PASS " if passed else "FAIL ") + label)
    raise SystemExit(0 if all(passed for _, passed in checks) else 1)
