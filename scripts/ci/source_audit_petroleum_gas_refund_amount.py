#!/usr/bin/env python3
"""Pinned source audit for Petroleum Gas Tax Order art. 12(3)(1)."""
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
UNIT_ID = "NORM|348aa5c1361226e3326d16cf2dba0b57889ed9e7195ff507130ac27e3d7ae659"
SOURCE_PATH = "LawBody[2]/MainProvision/MainProvision[12]/Article:12/Article#12/Paragraph#3/Item#1/ItemSentence/Column#2/Sentence#1"
SOURCE_FRAGMENT = (
    "販売代金の領収をすることができなくなつた課税石油ガスの重量"
    "（石油ガス税を免除されるものの重量を除く。次号において同じ。）につき、"
    "当該課税石油ガスを石油ガスの充てん場から移出した日において適用された"
    "石油ガス税の税率により計算した金額"
    "（当該金額のうち、他の法律の規定により控除又は還付を受ける"
    "石油ガス税額に相当する金額を除く。同号において同じ。）"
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
    impl_path = REPO / "JapanTaxLaw/PetroleumGasRefundAmount.lean"
    spec_path = REPO / "JapanTaxLaw/PetroleumGasRefundAmountSpec.lean"
    tests_path = REPO / "JapanTaxLaw/PetroleumGasRefundAmountTests.lean"
    impl = impl_path.read_text(encoding="utf-8") if impl_path.is_file() else ""
    spec = spec_path.read_text(encoding="utf-8") if spec_path.is_file() else ""
    tests = tests_path.read_text(encoding="utf-8") if tests_path.is_file() else ""
    review_path = REPO / "docs/adversarial/reviews-petroleum-gas-refund-amount.md"
    review = review_path.read_text(encoding="utf-8") if review_path.is_file() else ""
    return [
        ("inventory current revision matches the pinned revision", bool(
            law and law.get("current_revision", {}).get("law_revision_id") == REVISION)),
        ("raw snapshot SHA-256 matches", hashlib.sha256(raw_bytes).hexdigest() == RAW_SHA256),
        ("Article 12(3)(1) exact formula exists in official text", bool(matching)),
        ("normative unit id, exact task text and structural path match", bool(
            task and task.get("source_path") == SOURCE_PATH and task.get("text") == SOURCE_FRAGMENT
            and UNIT_ID in impl and SOURCE_PATH in impl)),
        ("model requires credit to be within the gross amount instead of silently clamping", all(
            x in impl for x in ("creditWithinGross", "credit ≤ weight * rate", "does not define a statutory zero-floor"))),
        ("independent spec uses the source-bounded amount and has a bridge", all(
            x in spec for x in ("specRefund", "creditWithinGross", "agreeRefund"))),
        ("tests cover partial, exact-full, zero, invalid over-credit domain and generic bridge", all(
            x in tests for x in ("= 4000", "= 0", "¬ 6000 ≤ 100 * 50", "agreeRefund"))),
        ("review checkpoint preserves unresolved source/application facts", all(
            x in review for x in ("LEGAL_REVIEW_PENDING", "caller-established", "rounding", "H:", "T:", "D:", "C:", "U:"))),
    ]


def main() -> int:
    checks = audit()
    for label, ok in checks:
        print(f"{'PASS' if ok else 'FAIL'} {label}")
    return 0 if all(ok for _, ok in checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
