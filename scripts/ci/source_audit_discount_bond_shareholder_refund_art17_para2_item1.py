#!/usr/bin/env python3
"""Pinned source audit for Reciprocity Decree Article 17(2)(1)."""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "scripts/ci"))
import task_queue as tq  # noqa: E402

LAW_ID = "337CO0000000227"
REVISION = "337CO0000000227_20260401_508CO0000000083"
RAW_REL = f"data/raw/{REVISION}.law.json"
RAW_SHA256 = "3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f"
UNIT_ID = "NORM|bc1fb2521cda4cadd7f707a4ec31354a1f83d8ccc219e4502cb5cc0aae0fe26f"
SOURCE_PATH = "LawBody[3]/MainProvision/MainProvision[0]/Article:17/Article#17/Paragraph#2/Item#1/ItemSentence/Column#2/Sentence#1"
SOURCE_FRAGMENT = (
    "株主等対象償還差益に対する所得税の額（当該株主等対象償還差益に係る割引債の償還差益に対する"
    "源泉徴収による所得税の額に当該割引債の償還差益の額のうちに当該株主等対象償還差益の額の占める割合を"
    "乗じて計算した金額をいう。次号において同じ。）に当該外国法人の当該割引債に係る所有期間割合を乗じて"
    "計算した金額から当該株主等対象償還差益に係る期間対応差益（当該株主等対象償還差益に当該外国法人の"
    "当該割引債に係る所有期間割合を乗じて計算した金額をいう。）に百分の十の税率を乗じて計算した金額を"
    "控除した残額に相当する金額"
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
                     if n.get("tag") == "Article" and str((n.get("attr") or {}).get("Num", "")) == "17"]
    matching = [n for n in article_nodes if SOURCE_FRAGMENT in flat(n)]
    impl_path = REPO / "JapanTaxLaw/DiscountBondShareholderRefundArt17Para2Item1.lean"
    spec_path = REPO / "JapanTaxLaw/DiscountBondShareholderRefundArt17Para2Item1Spec.lean"
    tests_path = REPO / "JapanTaxLaw/DiscountBondShareholderRefundArt17Para2Item1Tests.lean"
    impl = impl_path.read_text(encoding="utf-8") if impl_path.is_file() else ""
    spec = spec_path.read_text(encoding="utf-8") if spec_path.is_file() else ""
    tests = tests_path.read_text(encoding="utf-8") if tests_path.is_file() else ""
    review_path = REPO / "docs/adversarial/reviews-discount-bond-shareholder-refund-art17-para2-item1.md"
    review = review_path.read_text(encoding="utf-8") if review_path.is_file() else ""
    return [
        ("inventory current revision matches the pinned revision", bool(
            law and law.get("current_revision", {}).get("law_revision_id") == REVISION)),
        ("raw snapshot SHA-256 matches", hashlib.sha256(raw_bytes).hexdigest() == RAW_SHA256),
        ("Article 17(2)(1) exact refund formula occurs in official text", bool(matching)),
        ("normative unit id, exact task text and structural path match", bool(
            task and task.get("source_path") == SOURCE_PATH and task.get("text") == SOURCE_FRAGMENT
            and UNIT_ID in impl and SOURCE_PATH in impl)),
        ("model uses exact numerator and a positive common denominator without rounding", all(
            x in impl for x in ("tenPercentDenominator * withheldTax * shareholderGain * periodNumerator",
                                "totalGain * periodDenominator", "denominatorPositive"))),
        ("independent specification and bridge are present", all(
            x in spec for x in ("specRefundAmount", "implementation_matches_spec"))),
        ("tests cover partial, full and zero ownership-period fractions", all(
            x in tests for x in ("⟨4000, 2000", "⟨4000, 1000", "⟨0, 3000", "implementation_matches_spec"))),
        ("review checkpoint states remaining human-review limits", all(
            x in review for x in ("LEGAL_REVIEW_PENDING", "caller-established", "period-fraction", "H:", "T:", "D:", "C:", "U:"))),
    ]


def main() -> int:
    checks = audit()
    for label, ok in checks:
        print(f"{'PASS' if ok else 'FAIL'} {label}")
    return 0 if all(ok for _, ok in checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
