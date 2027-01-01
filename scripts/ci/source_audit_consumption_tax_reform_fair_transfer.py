#!/usr/bin/env python3
"""Exact source/model audit for ConsumptionTaxReformFairTransfer art.7(1)(一)ホ."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq

LAW_ID = "424AC0000000068"
REVISION = "424AC0000000068_20250401_506AC0000000046"
UID = "NORM|aede3e35dc7ff67cbf5e8a9d57e84f68f7023b360f7edf6265c0f2c08b36cd78"
RAW = "data/raw/424AC0000000068_20250401_506AC0000000046.law.json"
SHA = "86ab35fb645863e452014e3d70e0f8a6e00f3c7d0a48569c520499c06dadca64"
PIN = "data/TRANSCRIPTION_PINS/ConsumptionTaxReformFairTransfer.json"
MODEL = "JapanTaxLaw/ConsumptionTaxReformFairTransfer.lean"
SPEC = "JapanTaxLaw/ConsumptionTaxReformFairTransferSpec.lean"
TESTS = "JapanTaxLaw/ConsumptionTaxReformFairTransferTests.lean"
FIELDS = (
    "considersPhasedIncrease", "recordsAimToAvoidPassThroughHindrance",
    "recordsBusinessRealityAssessment", "recordsStrongerMeasures",
    "recordsGuidanceDisseminationAndConsultation",
    "recordsSmallBusinessConsultationAndTraining",
    "recordsUnfairTradeEnforcementAndMonitoring",
    "recordsPriceIncreaseInvestigationAndOversight",
    "recordsCabinetCoordinationHeadquarters",
    "recordsNecessaryCompetitionAndSubcontractLawMeasures",
)
ACTIONS = (
    "事業者等が消費税の転嫁及び価格表示等に関して行う行為についての指針",
    "中小事業者向けに相談の場を設置するとともに、講習会の開催等",
    "不公正な取引の取締り及び監視の強化",
    "便乗値上げ防止のための調査、監督及び指導",
    "本部を内閣に設置すること",
    "必要な法制上の措置を講ずること",
)


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    raw_bytes = (REPO / RAW).read_bytes()
    pin = json.loads((REPO / PIN).read_text(encoding="utf-8"))
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    impl = (REPO / MODEL).read_text(encoding="utf-8")
    spec = (REPO / SPEC).read_text(encoding="utf-8")
    tests = (REPO / TESTS).read_text(encoding="utf-8")
    review = (REPO / "docs/adversarial/reviews-consumption-tax-reform-fair-transfer.md").read_text(encoding="utf-8")
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text(encoding="utf-8")
    exact = pin.get("source_text", "")
    raw_text = (REPO / RAW).read_text(encoding="utf-8")
    return [
        ("current enforced law and revision match", len(laws) == 1 and current.get("law_revision_id") == REVISION and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw source hash matches", hashlib.sha256(raw_bytes).hexdigest() == SHA),
        ("queue id, exact path, text and classification match", len(units) == 1 and units[0].get("source_path") == pin.get("source_path") and units[0].get("text") == exact and units[0].get("kind") == "CONDITION" and units[0].get("decomposed") is True and units[0].get("unhandled_conditions") == []),
        ("pin binds exact unit and metadata", pin.get("normative_id") == UID and pin.get("law_id") == LAW_ID and pin.get("revision") == REVISION and pin.get("source_sha256") == SHA and pin.get("paragraph") == "1" and pin.get("item") == "1" and pin.get("subitem1") == "5" and len(exact) == 118),
        ("model records all ten framework elements", "recordedFrameworkComplete" in impl and all(field in impl for field in FIELDS)),
        ("independent Prop specification and agreement theorem exist", "def specRecordedFrameworkComplete" in spec and "agreeRecordedFrameworkComplete" in spec and "recordedFrameworkComplete f = true ↔ specRecordedFrameworkComplete f" in spec),
        ("tests cover each omitted element and universal agreement", all(("with " + field + " := false") in tests for field in FIELDS) and "agreeRecordedFrameworkComplete f" in tests),
        ("six subordinate measure descriptions are source-backed", all(action in raw_text for action in ACTIONS) and all(field in impl for field in FIELDS[4:])),
        ("adversarial review preserves structural and legal boundaries", all(s in review for s in ("## H", "## T", "## D", "## C", "## U", "LEGAL_REVIEW_PENDING", "not a legal sufficiency conclusion"))),
        ("exact sentence is registered in transcription audit", "ConsumptionTaxReformFairTransfer exact queue unit" in trans and exact in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
