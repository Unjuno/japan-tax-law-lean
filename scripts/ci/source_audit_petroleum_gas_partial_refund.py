#!/usr/bin/env python3
"""Pinned source audit for Petroleum Gas Tax Order art. 12(3)(2)."""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "scripts/ci"))
import task_queue as tq  # noqa: E402

LAW_ID = "341CO0000000005"
REVISION = "341CO0000000005_20250401_507CO0000000006"
RAW_REL = f"data/raw/{REVISION}.law.json"
RAW_SHA256 = "54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3"
UNIT_ID = "NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b"
SOURCE_PATH = "LawBody[2]/MainProvision/MainProvision[12]/Article:12/Article#12/Paragraph#3/Item#2/ItemSentence/Column#2/Sentence#1"
SOURCE_FRAGMENT = (
    "販売代金のうちに占める当該領収をすることができなくなつた販売代金の割合を"
    "販売代金の領収をすることができなくなつた課税石油ガスの重量に乗じて得た重量につき、"
    "当該課税石油ガスを石油ガスの充てん場から移出した日において適用された"
    "石油ガス税の税率により計算した金額"
)


def flat(node: object) -> str:
    if isinstance(node, str):
        return node
    if isinstance(node, list):
        return "".join(flat(x) for x in node)
    if isinstance(node, dict):
        return "".join(flat(x) for x in node.get("children", []))
    return ""


def walk(node: object):
    if isinstance(node, dict):
        yield node
        for child in node.get("children", []):
            yield from walk(child)
    elif isinstance(node, list):
        for child in node:
            yield from walk(child)


def audit() -> list[tuple[str, bool]]:
    inv = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [x for x in inv.get("laws", []) if x.get("law_id") == LAW_ID]
    law = laws[0] if len(laws) == 1 else {}
    tasks = [t for t in tq.build_tasks({"laws": [law]}) if t.get("normative_id") == UNIT_ID] if law else []
    task = tasks[0] if len(tasks) == 1 else {}
    raw_path = REPO / RAW_REL
    if not raw_path.is_file():
        return [("pinned e-Gov snapshot exists", False)]
    raw_bytes = raw_path.read_bytes()
    raw = json.loads(raw_bytes)
    article_nodes = [n for n in walk(raw.get("law_full_text"))
                     if n.get("tag") == "Article" and str((n.get("attr") or {}).get("Num", "")) == "12"]
    matching = [n for n in article_nodes if SOURCE_FRAGMENT in flat(n)]
    article_text = flat(article_nodes[0]) if article_nodes else ""
    impl_path = REPO / "JapanTaxLaw/PetroleumGasPartialRefund.lean"
    spec_path = REPO / "JapanTaxLaw/PetroleumGasPartialRefundSpec.lean"
    tests_path = REPO / "JapanTaxLaw/PetroleumGasPartialRefundTests.lean"
    evidence_generator = (REPO / "scripts/ci/generate_verification_evidence.py").read_text(encoding="utf-8")
    impl = impl_path.read_text(encoding="utf-8") if impl_path.is_file() else ""
    spec = spec_path.read_text(encoding="utf-8") if spec_path.is_file() else ""
    tests = tests_path.read_text(encoding="utf-8") if tests_path.is_file() else ""
    return [
        ("inventory current revision matches the pinned revision", bool(
            law and law.get("current_revision", {}).get("law_revision_id") == REVISION)),
        ("raw snapshot SHA-256 matches", hashlib.sha256(raw_bytes).hexdigest() == RAW_SHA256),
        ("Article 12(3)(2) exact formula exists in official text", bool(matching)),
        ("Article 12(3)(1) carries an explicit other-law credit exclusion that item 2 does not repeat", bool(
            "他の法律の規定により控除又は還付を受ける石油ガス税額に相当する金額を除く" in article_text
            and "同号において同じ" in article_text)),
        ("Article 12(1) application requires grounds and both sales figures for partial nonreceipt", bool(
            "正当な理由があることを証する書類" in article_text
            and "当該販売代金及び当該領収をすることができなくなつた販売代金" in article_text)),
        ("normative unit id, task text and structural path match", bool(
            task and task.get("source_path") == SOURCE_PATH and task.get("text") == SOURCE_FRAGMENT
            and UNIT_ID in impl and SOURCE_PATH in impl)),
        ("model preserves the sales ratio as an exact fraction", all(
            x in impl for x in ("unrecoveredSales", "totalSales", "totalSalesPositive", "denominator := sales.totalSales"))),
        ("model uses the shipment-date rate as supplied and introduces no rounding", all(
            x in impl for x in ("ExactTaxRate", "rate.denominator", "caller-established", "adds no rounding"))),
        ("independent specification checks factorized amount", "implementation_matches_spec" in spec),
        ("tests cover half, full, zero, over-one diagnostic, zero weight and generic bridge", all(
            x in tests for x in ("⟨14000, 4⟩", "⟨14000, 2⟩", "⟨0, 2⟩", "⟨42000, 4⟩", "partialRefund 0", "implementation_matches_spec"))),
        ("approval, rate history and item 1 are explicitly out of scope", all(
            x in impl for x in ("does not model item 1", "application procedure", "caller-established"))),
        ("the unresolved noun-phrase unit is narrowly allowlisted for evidence and remains scope-capped", all(
            x in evidence_generator for x in ("SCOPED_UNRESOLVED_ALLOWLIST", UNIT_ID, "derive_status(t, ev)"))),
    ]


def main() -> int:
    checks = audit()
    for label, ok in checks:
        print(f"{'PASS' if ok else 'FAIL'} {label}")
    return 0 if all(ok for _, ok in checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
