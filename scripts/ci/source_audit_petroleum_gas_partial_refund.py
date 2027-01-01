#!/usr/bin/env python3
"""Exact-unit source audit for 石油ガス税法施行令 art.12(3)(2)."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq

LAW_ID = "341CO0000000005"
REVISION = "341CO0000000005_20250401_507CO0000000006"
UID = "NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b"
RAW = "data/raw/341CO0000000005_20250401_507CO0000000006.law.json"
SHA = "54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3"
SOURCE_PATH = (
    "LawBody[2]/MainProvision/MainProvision[12]/Article:12/Article#12/"
    "Paragraph#3/Item#2/ItemSentence/Column#2/Sentence#1"
)
EXACT = (
    "販売代金のうちに占める当該領収をすることができなくなつた販売代金の割合を"
    "販売代金の領収をすることができなくなつた課税石油ガスの重量に乗じて得た重量につき、"
    "当該課税石油ガスを石油ガスの充てん場から移出した日において適用された"
    "石油ガス税の税率により計算した金額"
)


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    source_file = REPO / RAW
    raw_bytes = source_file.read_bytes() if source_file.is_file() else b""
    raw = json.loads(raw_bytes) if raw_bytes else {}
    law = laws[0] if len(laws) == 1 else {}
    current = law.get("current_revision", {})
    units = [unit for unit in tq.build_tasks({"laws": laws}) if unit.get("normative_id") == UID] if laws else []
    impl = (REPO / "JapanTaxLaw/PetroleumGasPartialRefund.lean").read_text(encoding="utf-8")
    spec = (REPO / "JapanTaxLaw/PetroleumGasPartialRefundSpec.lean").read_text(encoding="utf-8")
    tests = (REPO / "JapanTaxLaw/PetroleumGasPartialRefundTests.lean").read_text(encoding="utf-8")
    doc = (REPO / "docs/UNIT_PETROLEUM_GAS_PARTIAL_REFUND.md").read_text(encoding="utf-8")
    transcription = (REPO / "scripts/ci/transcription_audit.py").read_text(encoding="utf-8")
    checks = [
        ("single inventory law and current enforced revision",
         len(laws) == 1 and current.get("law_revision_id") == REVISION
         and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot SHA-256 is pinned", hashlib.sha256(raw_bytes).hexdigest() == SHA),
        ("exact normative id and source coordinates",
         len(units) == 1 and units[0].get("source_path") == SOURCE_PATH
         and units[0].get("text") == EXACT),
        ("item 1 and item 2 are distinguishable",
         "NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b" in impl
         and "art.12(3)(2)" in impl),
        ("implementation retains exact fraction without rounding",
         "numerator := unreceivedSalePrice * unreceivedGasWeight * taxRate" in impl
         and "denominator := totalSalePrice" in impl
         and "ExactYen" in impl),
        ("positive-total precondition implies a positive denominator",
         "theorem denominator_positive" in impl and "(h : 0 < totalSalePrice)" in impl
         and "denominator_positive 3 1 1 1" in tests),
        ("independent spec and universal product bridge are present",
         "specPartialRefundAmount" in spec and "agreePartialRefundAmount" in spec),
        ("kernel tests include fractional, all-unreceived, and zero boundaries",
         all(marker in tests for marker in (
             "partialRefundAmount 3 1 1 1", "partialRefundAmount 100 100 8 10",
             "partialRefundAmount 100 0 8 10", "agreePartialRefundAmount 100 25 8 10"))),
        ("unit document records caller-established conditions and review status",
         all(marker in doc for marker in ("total sale price must be positive",
             "caller supplies", "LEGAL_REVIEW_PENDING"))),
        ("registered transcription audit anchors this exact source clause",
         "PetroleumGasPartialRefund.lean" in transcription and EXACT in transcription),
    ]
    return checks


if __name__ == "__main__":
    results = audit()
    for label, passed in results:
        print(("PASS " if passed else "FAIL ") + label)
    raise SystemExit(0 if all(passed for _, passed in results) else 1)
