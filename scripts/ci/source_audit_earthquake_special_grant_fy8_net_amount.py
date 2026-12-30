#!/usr/bin/env python3
"""Exact source audit for the FY8 earthquake grant net amount clause."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq

LAW_ID = "508M60000008066"
REVISION = "508M60000008066_20260427_000000000000000"
UID = "NORM|15884c004dd21457b4492da7e834069e041574d94f5f8ce0d9f0601259f2f634"
RAW = "data/raw/508M60000008066_20260427_000000000000000.law.json"
SHA = "06310828571d9ed4bc4b9560e72d830678727cc8a80ee36d9bfc54e85a3199b2"
SOURCE_PATH = ("LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/"
               "Paragraph#1/Item#59/Subitem1#1/Subitem1Sentence/Column#2/Sentence#1")
EXACT = (
    "東日本大震災について、総務大臣が調査した次の表の上欄に掲げる項目ごとの数値に、"
    "それぞれ下欄に掲げる額を乗じて得た額の合算額から平成二十三年度分の特別交付税及び"
    "震災復興特別交付税並びに平成二十四年度分、平成二十五年度分、平成二十六年度分、"
    "平成二十七年度分、平成二十八年度分、平成二十九年度分、平成三十年度分、令和元年度分、"
    "令和二年度分、令和三年度分、令和四年度分、令和五年度分、令和六年度分及び"
    "令和七年度分の震災復興特別交付税の額の算定の基礎に算入された額を控除した額"
    "（当該額が負数となるときは、零とする。）"
)


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    raw_bytes = (REPO / RAW).read_bytes()
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    impl = (REPO / "JapanTaxLaw/EarthquakeSpecialGrantFY8NetAmount.lean").read_text(encoding="utf-8")
    spec = (REPO / "JapanTaxLaw/EarthquakeSpecialGrantFY8NetAmountSpec.lean").read_text(encoding="utf-8")
    tests = (REPO / "JapanTaxLaw/EarthquakeSpecialGrantFY8NetAmountTests.lean").read_text(encoding="utf-8")
    doc = (REPO / "docs/UNIT_EARTHQUAKE_SPECIAL_GRANT_FY8_NET_AMOUNT.md").read_text(encoding="utf-8")
    transcription = (REPO / "scripts/ci/transcription_audit.py").read_text(encoding="utf-8")
    return [
        ("single law and current enforced revision", len(laws) == 1 and current.get("law_revision_id") == REVISION and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot SHA-256", hashlib.sha256(raw_bytes).hexdigest() == SHA),
        ("exact normative id, coordinates, and clause", len(units) == 1 and units[0].get("source_path") == SOURCE_PATH and units[0].get("text") == EXACT),
        ("implementation models subtraction with natural-number floor", "scheduleTotalYen - previouslyIncludedYen" in impl and "netAmount_zero_when_prior_covers_schedule" in impl),
        ("spec provides independent conditional residual", "specNetAmountYen" in spec and "agreeNetAmountYen" in spec),
        ("kernel tests cover residual and floor boundaries", all(s in tests for s in ("netAmountYen 1000 350", "netAmountYen 100 100", "netAmountYen 100 101"))),
        ("unit document records input scope and pending legal review", all(s in doc for s in ("caller", "LEGAL_REVIEW_PENDING"))),
        ("transcription audit anchors exact source", "EarthquakeSpecialGrantFY8NetAmount.lean" in transcription and EXACT in transcription),
    ]


if __name__ == "__main__":
    results = audit()
    for label, passed in results:
        print(("PASS " if passed else "FAIL ") + label)
    raise SystemExit(0 if all(passed for _, passed in results) else 1)
