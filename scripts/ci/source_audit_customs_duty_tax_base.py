#!/usr/bin/env python3
"""Pinned e-Gov source audit for Customs Tariff Act art. 3(1) base kinds."""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "scripts/ci"))
import task_queue as tq  # noqa: E402

LAW_ID = "143AC0000000054"
REVISION = "143AC0000000054_20260601_508AC0000000005"
RAW_REL = f"data/raw/{REVISION}.law.json"
RAW_SHA256 = "924a01d3014fd93ea50c6588d5a7ed414becef2ca806918081a18a6ef986ae9c"
UNIT_ID = "NORM|88116e54e6374f3a288fd1aa1e79fc8167d6e733288dae64920deaaa35ab05ba"
SOURCE_PATH = "LawBody[1]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#1/ParagraphSentence/Sentence#1"
SOURCE_TEXT = "関税は、輸入貨物の価格又は数量を課税標準として課するものとし、その税率は、別表による。"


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
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [x for x in inventory.get("laws", []) if x.get("law_id") == LAW_ID]
    law = laws[0] if len(laws) == 1 else {}
    tasks = [t for t in tq.build_tasks({"laws": [law]}) if t.get("normative_id") == UNIT_ID] if law else []
    task = tasks[0] if len(tasks) == 1 else {}
    raw_path = REPO / RAW_REL
    if not raw_path.is_file():
        return [("pinned e-Gov snapshot exists", False)]
    raw_bytes = raw_path.read_bytes()
    doc = json.loads(raw_bytes)
    articles = [n for n in walk(doc.get("law_full_text"))
                if n.get("tag") == "Article" and str((n.get("attr") or {}).get("Num", "")) == "3"]
    main_article_text = "".join(flat(n) for n in articles)
    module = REPO / "JapanTaxLaw/CustomsDutyTaxBase.lean"
    spec = REPO / "JapanTaxLaw/CustomsDutyTaxBaseSpec.lean"
    tests = REPO / "JapanTaxLaw/CustomsDutyTaxBaseTests.lean"
    implementation = module.read_text(encoding="utf-8") if module.is_file() else ""
    specification = spec.read_text(encoding="utf-8") if spec.is_file() else ""
    test_text = tests.read_text(encoding="utf-8") if tests.is_file() else ""
    return [
        ("inventory current revision matches the pinned e-Gov revision",
         bool(law and law.get("current_revision", {}).get("law_revision_id") == REVISION)),
        ("raw snapshot SHA-256 matches the committed pin",
         hashlib.sha256(raw_bytes).hexdigest() == RAW_SHA256),
        ("Article 3 contains the complete exact source sentence", SOURCE_TEXT in main_article_text),
        ("source sentence and exact normative unit/path are pinned",
         bool(task and task.get("source_path") == SOURCE_PATH and task.get("text") == SOURCE_TEXT
              and UNIT_ID in implementation and SOURCE_PATH in implementation)),
        ("implementation distinguishes price and quantity bases",
         all(x in implementation for x in ("importedGoodsPrice", "importedGoodsQuantity", "別表"))),
        ("independent specification compares both input branches",
         "implementation_matches_spec" in specification and "specBaseValue" in specification),
        ("tests cover both bases, generic bridge, and units remain separate",
         all(x in test_text for x in ("12500", "= 7", "implementation_matches_spec"))),
        ("schedule rates and classification are explicitly outside this slice",
         all(x in implementation for x in ("does not classify goods", "does not", "unverified source units"))),
    ]


def main() -> int:
    checks = audit()
    for label, ok in checks:
        print(f"{'PASS' if ok else 'FAIL'} {label}")
    return 0 if all(ok for _, ok in checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
