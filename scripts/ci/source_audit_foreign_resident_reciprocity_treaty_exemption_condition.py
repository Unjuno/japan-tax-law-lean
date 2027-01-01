#!/usr/bin/env python3
"""Exact-source audit for the ForeignResidentReciprocity treaty condition unit."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq

LAW_ID = "428M60000048005"
REVISION = "428M60000048005_20260101_506M60000048004"
UID = "NORM|2c362fdc76cfac6ece5677bdc7ac897e0c1ac58cf8785cd0a3ab21c7cce183bf"
RAW = "data/raw/428M60000048005_20260101_506M60000048004.law.json"
SHA = "b4003dc47f324fd59a2249d122d88ba579392f342429293b6fb213114710b283"
PIN = "data/TRANSCRIPTION_PINS/ForeignResidentReciprocityTreatyExemptionCondition.json"
IMPL = "JapanTaxLaw/ForeignResidentReciprocityTreatyExemptionCondition.lean"
SPEC = "JapanTaxLaw/ForeignResidentReciprocityTreatyExemptionConditionSpec.lean"
TESTS = "JapanTaxLaw/ForeignResidentReciprocityTreatyExemptionConditionTests.lean"
REVIEW = "docs/adversarial/reviews-foreign-resident-reciprocity-treaty-exemption-condition.md"


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    raw_bytes = (REPO / RAW).read_bytes()
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    pin = json.loads((REPO / PIN).read_text(encoding="utf-8"))
    exact = pin.get("source_text", "")
    impl = (REPO / IMPL).read_text(encoding="utf-8")
    spec = (REPO / SPEC).read_text(encoding="utf-8")
    tests = (REPO / TESTS).read_text(encoding="utf-8")
    review = (REPO / REVIEW).read_text(encoding="utf-8")
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text(encoding="utf-8")
    return [
        ("current enforced law and revision match", len(laws) == 1 and current.get("law_revision_id") == REVISION and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw source SHA-256 matches", hashlib.sha256(raw_bytes).hexdigest() == SHA),
        ("queue id, path, exact text and classification match", len(units) == 1 and units[0].get("source_path") == pin.get("source_path") and units[0].get("text") == exact and units[0].get("kind") == "REFERENCE" and units[0].get("decomposed") is True),
        ("pin binds the exact law unit", pin.get("normative_id") == UID and pin.get("law_id") == LAW_ID and pin.get("revision") == REVISION and pin.get("source_sha256") == SHA and len(exact) == 176),
        ("model records all three source alternatives and limits its claim", all(s in impl for s in ("noDomesticEstablishment", "notAttributableToEstablishment", "amountWithinTreatyLimit", "not a legal eligibility test"))),
        ("independent proposition spec and correspondence theorem exist", all(s in spec for s in ("specRecordsListedAlternative", "agreesWithIndependentSpec", "facts.noDomesticEstablishment = true ∨"))),
        ("tests cover each alternative, none, and universal correspondence", all(s in tests for s in ("⟨false, false, false⟩", "⟨true, false, false⟩", "⟨false, true, false⟩", "⟨false, false, true⟩", "agreesWithIndependentSpec"))),
        ("mechanical review records H/T/D/C/U and legal review remains pending", UID in review and all(f"**{x}**" in review for x in "HTDCU") and "LEGAL_REVIEW_PENDING" in review),
        ("exact source unit is registered in transcription audit", "ForeignResidentReciprocityTreatyExemptionCondition exact queue unit" in trans and exact in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, passed in checks:
        print(("PASS " if passed else "FAIL ") + label)
    raise SystemExit(0 if all(passed for _, passed in checks) else 1)
