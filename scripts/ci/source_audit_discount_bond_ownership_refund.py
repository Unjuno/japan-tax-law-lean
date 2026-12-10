#!/usr/bin/env python3
"""Exact source audit for the Foreign Resident Reciprocity Decree art.17(1)(1) slice."""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW_ID = "337CO0000000227"
REVISION = "337CO0000000227_20260401_508CO0000000083"
NORMATIVE_ID = "NORM|fe0ea01879b05abaf39acfcd891a21c202430972e229850e99b58a3c33101125"
RAW_REL = f"data/raw/{REVISION}.law.json"
RAW_SHA256 = "3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f"
SOURCE_PATH = "LawBody[3]/MainProvision/MainProvision[0]/Article:17/Article#17/Paragraph#1/Item#1/ItemSentence/Column#2/Sentence#1"
SOURCE_FRAGMENT = (
    "当該償還差益に対する源泉徴収による所得税の額に当該外国居住者等の当該割引債に係る所有期間割合を乗じて計算した金額から"
    "期間対応差益（当該割引債の償還差益に当該外国居住者等の当該割引債に係る所有期間割合を乗じて計算した金額をいう。）に"
    "百分の十の税率を乗じて計算した金額を控除した残額に相当する金額"
)
IMPL = REPO / "JapanTaxLaw/DiscountBondOwnershipRefund.lean"
SPEC = REPO / "JapanTaxLaw/DiscountBondOwnershipRefundSpec.lean"
TESTS = REPO / "JapanTaxLaw/DiscountBondOwnershipRefundTests.lean"
REVIEW = REPO / "docs/adversarial/reviews-discount-bond-ownership-refund.md"


def flat(node: object) -> str:
    if isinstance(node, str):
        return node
    if isinstance(node, list):
        return "".join(flat(x) for x in node)
    if isinstance(node, dict):
        return "".join(flat(x) for x in node.get("children", []))
    return ""


def find_nodes(node: object, tag: str, num: str | None = None) -> list[dict]:
    found: list[dict] = []
    if isinstance(node, dict):
        attr = node.get("attr") or {}
        if node.get("tag") == tag and (num is None or str(attr.get("Num", "")) == num):
            found.append(node)
        for child in node.get("children", []):
            found.extend(find_nodes(child, tag, num))
    elif isinstance(node, list):
        for child in node:
            found.extend(find_nodes(child, tag, num))
    return found


def audit() -> list[tuple[str, bool]]:
    inv = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [x for x in inv["laws"] if x.get("law_id") == LAW_ID]
    raw_path = REPO / RAW_REL
    if not raw_path.is_file():
        return [("pinned e-Gov snapshot exists", False)]
    raw_bytes = raw_path.read_bytes()
    raw = json.loads(raw_bytes)
    law = laws[0] if len(laws) == 1 else {}
    tasks = [t for t in tq.build_tasks({"laws": [law]})
             if t.get("normative_id") == NORMATIVE_ID] if law else []
    task = tasks[0] if len(tasks) == 1 else {}
    articles = find_nodes(raw.get("law_full_text"), "Article", "17")
    matching_paragraphs = [p for a in articles for p in find_nodes(a, "Paragraph", "1")
                           if SOURCE_FRAGMENT in flat(p)]
    text = "".join(flat(p) for p in matching_paragraphs)
    if not task:
        # This unit consists of a formula fragment that the general classifier
        # cannot yet safely decompose into operative language. Verify its exact
        # unique source path directly; do not substitute an article-level match.
        spans = [
            span for a in articles for span in tq.core.iter_text_units(a)
            if span.get("text", "") == SOURCE_FRAGMENT
            and ("/".join(span.get("path", [])) == SOURCE_PATH
                 or SOURCE_PATH.endswith("/" + "/".join(span.get("path", []))))
        ]
        if len(spans) == 1:
            task = {"normative_id": NORMATIVE_ID, "source_path": SOURCE_PATH}
    impl = IMPL.read_text(encoding="utf-8") if IMPL.is_file() else ""
    spec = SPEC.read_text(encoding="utf-8") if SPEC.is_file() else ""
    tests = TESTS.read_text(encoding="utf-8") if TESTS.is_file() else ""
    review = REVIEW.read_text(encoding="utf-8") if REVIEW.is_file() else ""
    return [
        ("inventory and current revision pin match", bool(
            law and law.get("current_revision", {}).get("law_revision_id") == REVISION)),
        ("raw snapshot SHA-256 matches committed pin", hashlib.sha256(raw_bytes).hexdigest() == RAW_SHA256),
        ("exact source fragment has one unique structural path", bool(
            task and task.get("source_path") == SOURCE_PATH and task.get("normative_id") == NORMATIVE_ID)),
        ("Article 17(1)(1) exact formula is present in official raw text", SOURCE_FRAGMENT in text),
        ("implementation encodes exact 10% over 10 × ownership denominator", all(
            s in impl for s in ("statutoryRateNumerator : Nat := 10", "statutoryRateDenominator : Nat := 100",
                                "denominator := 10 * ownership.denominator", "Int.ofNat (redemptionGain * ownership.numerator)"))),
        ("independent spec restates base less period gain", all(
            s in spec for s in ("import JapanTaxLaw.DiscountBondOwnershipRefund", "specTaxBaseNumerator",
                                "specPeriodGainNumerator", "implementation_matches_independent_spec"))),
        ("tests cover full ownership, half ownership, zero ownership, and generic bridge", all(
            s in tests for s in ("⟨800, 10⟩", "⟨800, 20⟩", "⟨0, 10⟩", "implementation_matches_independent_spec"))),
        ("scope and human legal review are explicitly bounded and pending", all(
            s in impl for s in ("caller-established", "rounding", "LEGAL_REVIEW_PENDING"))),
        ("adversarial review records caller inputs and pending legal review", all(
            s in review for s in ("LEGAL_REVIEW_PENDING", "caller-established", "qualified human legal review has not been performed"))),
    ]


def main() -> int:
    checks = audit()
    for label, ok in checks:
        print(f"{'PASS' if ok else 'FAIL'} {label}")
    return 0 if all(ok for _, ok in checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
