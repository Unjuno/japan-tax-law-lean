#!/usr/bin/env python3
"""Exact source audit for the 3,000-square-metre gift-land condition."""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW_ID = "332CO0000000043"
REVISION = "332CO0000000043_20261101_507CO0000000127"
NORMATIVE_ID = "NORM|2cc2b71f6487afef706bd73f035592c54b770d10dd57e7cddbd9e5f4f51f8588"
RAW_REL = "data/raw/332CO0000000043_20261101_507CO0000000127.law.json"
RAW_SHA256 = "d0ad21a838fd3d2a3b107a001b91a31ee00c267dc776bcd608b0ef018cf5494d"
SOURCE_PATH = (
    "LawBody[3]/MainProvision/MainProvision[4]/Article:40_23/Article#40_23/"
    "Paragraph#1/Item#1/ItemSentence/Sentence#1"
)
QUOTE = "当該建築物の敷地の面積が三千平方メートル以上であること。"
IMPL = REPO / "JapanTaxLaw/GiftLand3000sqm.lean"
SPEC = REPO / "JapanTaxLaw/GiftLand3000sqmSpec.lean"
TESTS = REPO / "JapanTaxLaw/GiftLand3000sqmTests.lean"
DOC = REPO / "docs/UNIT_GIFT_LAND_3000_SQM.md"
REVIEW = REPO / "docs/adversarial/session_units_reviews.md"


def flat(node: object) -> str:
    if isinstance(node, str):
        return node
    if isinstance(node, list):
        return "".join(flat(x) for x in node)
    if isinstance(node, dict):
        return "".join(flat(x) for x in node.get("children", []))
    return ""


def find_articles(node: object) -> list[dict]:
    found: list[dict] = []
    if isinstance(node, dict):
        if node.get("tag") == "Article" and str((node.get("attr") or {}).get("Num", "")) == "40_23":
            found.append(node)
        for child in node.get("children", []):
            found.extend(find_articles(child))
    elif isinstance(node, list):
        for child in node:
            found.extend(find_articles(child))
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
    revision = law.get("current_revision", {})
    snapshot = law.get("raw_snapshot", {})
    tasks = [t for t in tq.build_tasks({"laws": [law]})
             if t.get("normative_id") == NORMATIVE_ID] if law else []
    task = tasks[0] if len(tasks) == 1 else {}
    articles = find_articles(raw.get("law_full_text"))
    article_text = flat(articles[0]) if len(articles) == 1 else ""
    whole_text = flat(raw.get("law_full_text"))
    impl = IMPL.read_text(encoding="utf-8")
    spec = SPEC.read_text(encoding="utf-8")
    tests = TESTS.read_text(encoding="utf-8")
    doc = DOC.read_text(encoding="utf-8")
    review = REVIEW.read_text(encoding="utf-8")
    review_start = review.find("### GiftLand3000sqm.lean")
    review_section = review[review_start:review_start + 4000] if review_start >= 0 else ""
    checks = [
        ("inventory identity and current revision match",
         len(laws) == 1 and revision.get("law_revision_id") == REVISION
         and revision.get("law_title") == "租税特別措置法施行令"),
        ("snapshot digest matches inventory and pinned SHA-256",
         hashlib.sha256(raw_bytes).hexdigest() == RAW_SHA256
         and snapshot.get("source_sha256", "").lower() == RAW_SHA256),
        ("normative ID resolves the exact Article 40-23(1) condition and path",
         len(tasks) == 1 and task.get("text") == QUOTE
         and task.get("source_path") == SOURCE_PATH
         and task.get("article") == "40_23" and task.get("paragraph") == "1"
         and task.get("kind") == "CONDITION"),
        ("source phrase occurs once in Article 40-23 and in the full law",
         len(articles) == 1 and article_text.count(QUOTE) == 1
         and whole_text.count(QUOTE) == 1),
        ("model uses an explicitly square-metre 3,000 threshold",
         "giftLandFloorSqM : Rat := 3000" in impl
         and "areaSqM : Rat" in impl
         and "giftLandFloorSqM <= areaSqM" in impl
         and "giftLandFloorSqM = 3000" in impl
         and "3000000" not in impl),
        ("independent specification uses 3,000 square metres and proves universal agreement",
         "specWithin (areaSqM : Rat)" in spec
         and "¬ areaSqM < 3000" in spec
         and "agree_thm (areaSqM : Rat)" in spec
         and "hasGiftLandAtLeast3000SqM areaSqM" in spec
         and "sorry" not in spec and "axiom " not in spec),
        ("kernel examples cover whole and fractional square-metre boundaries",
         all(s in tests for s in (
             "hasGiftLandAtLeast3000SqM 2999 = false",
             "hasGiftLandAtLeast3000SqM ((299999 : Rat) / 100) = false",
             "hasGiftLandAtLeast3000SqM 3000 = true",
             "hasGiftLandAtLeast3000SqM ((300001 : Rat) / 100) = true",
             "hasGiftLandAtLeast3000SqM 3001 = true",
             "agree ((299999 : Rat) / 100)", "agree 3000",
             "agree ((300001 : Rat) / 100)"))),
        ("unit note records source, units and pending human legal review",
         SOURCE_PATH in doc and NORMATIVE_ID in doc
         and "square metres" in doc and "LEGAL_REVIEW_PENDING" in doc),
        ("adversarial review records and corrects the prior scale mismatch",
         "独立再抽出" in review_section and "3,000,000" in review_section
         and "3000" in review_section and "LEGAL_REVIEW_PENDING" in review_section),
    ]
    return checks


def main() -> int:
    checks = audit()
    for label, ok in checks:
        print(f"{'PASS' if ok else 'FAIL'} {label}")
    return 0 if all(ok for _, ok in checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
