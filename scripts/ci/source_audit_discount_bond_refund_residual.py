#!/usr/bin/env python3
"""Exact source audit for Foreign Resident Mutual Exemption Order art.17(1)(1)."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq

LAW_ID = "337CO0000000227"
REVISION = "337CO0000000227_20260401_508CO0000000083"
UID = "NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68"
RAW = "data/raw/337CO0000000227_20260401_508CO0000000083.law.json"
SHA = "3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f"
SOURCE_PATH = ("LawBody[3]/MainProvision/MainProvision[0]/Article:17/Article#17/"
               "Paragraph#1/Item#1/ItemSentence/Column#2/Sentence#1")
EXACT = (
    "当該償還差益に対する源泉徴収による所得税の額に当該外国居住者等の当該割引債に係る所有期間割合を"
    "乗じて計算した金額から期間対応差益（当該割引債の償還差益に当該外国居住者等の当該割引債に係る"
    "所有期間割合を乗じて計算した金額をいう。）に百分の十の税率を乗じて計算した金額を控除した残額に相当する金額"
)


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    raw_bytes = (REPO / RAW).read_bytes()
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    impl = (REPO / "JapanTaxLaw/DiscountBondRefundResidual.lean").read_text(encoding="utf-8")
    spec = (REPO / "JapanTaxLaw/DiscountBondRefundResidualSpec.lean").read_text(encoding="utf-8")
    tests = (REPO / "JapanTaxLaw/DiscountBondRefundResidualTests.lean").read_text(encoding="utf-8")
    doc = (REPO / "docs/UNIT_DISCOUNT_BOND_REFUND_RESIDUAL.md").read_text(encoding="utf-8")
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text(encoding="utf-8")
    return [
        ("inventory has one current enforced revision", len(laws) == 1 and current.get("law_revision_id") == REVISION and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw source hash is exact", hashlib.sha256(raw_bytes).hexdigest() == SHA),
        ("normative id, coordinates and source clause match", len(units) == 1 and units[0].get("source_path") == SOURCE_PATH and units[0].get("text") == EXACT),
        ("implementation uses signed exact residual numerator", "Int.ofNat (withholdingTax * ownershipNumerator * 10)" in impl and "Int.ofNat (redemptionGain * ownershipNumerator)" in impl),
        ("implementation denominator represents d times ten", "ownershipDenominator * 10" in impl),
        ("spec is independently factored and bridged", "specRefundResidualNumerator" in spec and "agreeRefundResidualNumerator" in spec),
        ("kernel tests cover positive and negative residuals", all(s in tests for s in ("refundResidualNumerator 20 10 1", "refundResidualNumerator 1 20 1 = -10"))),
        ("documentation preserves art.17(6) rounding boundary", all(s in doc for s in ("art.26-12(2)", "LEGAL_REVIEW_PENDING", "before rounding"))),
        ("transcription audit pins the exact module clause", "DiscountBondRefundResidual.lean" in trans and EXACT in trans),
    ]


if __name__ == "__main__":
    results = audit()
    for label, ok in results:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in results) else 1)
