#!/usr/bin/env python3
"""Pinned audit of National Tax Appeals Branch Directory art. 1 and table."""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "scripts/ci"))
import task_queue as tq  # noqa: E402

LAW_ID = "345M50000040017"
REVISION = "345M50000040017_20260710_508M60000040048"
RAW_REL = f"data/raw/{REVISION}.law.json"
RAW_SHA256 = "6b4d77c1f3a0d232fe64d6a171e0b30dcaac7edde25c0d910227f559c2a4b221"
UNIT_ID = "NORM|a11280c637a5ae6f1fc4d92f686be23e45f97cdb3ab9664aca6828809dedc5a3"
ARTICLE_PATH = "LawBody[2]/MainProvision/MainProvision[0]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1"
TABLE_REL = "data/NATIONAL_TAX_APPEALS_BRANCH_DIRECTORY_APPENDED_TABLE_CELLS.json"
ARTICLE_TEXT = "国税不服審判所の支部（以下「支部」という。）の名称、位置及び管轄区域は、別表のとおりとする。"
IMPL_REL = "JapanTaxLaw/NationalTaxAppealsBranchDirectory.lean"
SPEC_REL = "JapanTaxLaw/NationalTaxAppealsBranchDirectorySpec.lean"
TEST_REL = "JapanTaxLaw/NationalTaxAppealsBranchDirectoryTests.lean"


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


def immediate(node: dict, tag: str) -> list[dict]:
    return [x for x in node.get("children", []) if isinstance(x, dict) and x.get("tag") == tag]


def table_cells(doc: dict) -> list[dict]:
    apps = [x for x in walk(doc.get("law_full_text")) if x.get("tag") == "AppdxTable"]
    if len(apps) != 1:
        return []
    tables = [x for x in walk(apps[0]) if x.get("tag") == "Table"]
    if len(tables) != 1:
        return []
    cells = []
    for row_index, row in enumerate(immediate(tables[0], "TableRow")):
        for col_index, col in enumerate(immediate(row, "TableColumn")):
            cells.append({
                "law_id": LAW_ID,
                "revision": REVISION,
                "raw_snapshot": RAW_REL.replace("/", "\\"),
                "raw_sha256": RAW_SHA256,
                "source_path": f"LawBody/AppdxTable[0]/TableStruct/Table/TableRow[{row_index}]/TableColumn[{col_index}]",
                "table_row": row_index,
                "table_column": col_index,
                "text": flat(col),
                "tag": "TableColumn",
            })
    return cells


def audit() -> list[tuple[str, bool]]:
    inv = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [x for x in inv.get("laws", []) if x.get("law_id") == LAW_ID]
    law = laws[0] if len(laws) == 1 else {}
    tasks = [t for t in tq.build_tasks({"laws": [law]}) if t.get("normative_id") == UNIT_ID] if law else []
    task = tasks[0] if len(tasks) == 1 else {}
    raw_path = REPO / RAW_REL
    table_path = REPO / TABLE_REL
    if not raw_path.is_file() or not table_path.is_file():
        return [("pinned raw snapshot and cell extraction exist", raw_path.is_file() and table_path.is_file())]
    raw_bytes = raw_path.read_bytes()
    raw = json.loads(raw_bytes)
    extracted = json.loads(table_path.read_text(encoding="utf-8"))
    source_cells = table_cells(raw)
    article_matches = [x for x in walk(raw.get("law_full_text"))
                       if x.get("tag") == "Article" and str((x.get("attr") or {}).get("Num", "")) == "1"
                       and ARTICLE_TEXT in flat(x)]
    impl_path, spec_path, test_path = (REPO / p for p in (IMPL_REL, SPEC_REL, TEST_REL))
    impl = impl_path.read_text(encoding="utf-8") if impl_path.is_file() else ""
    spec = spec_path.read_text(encoding="utf-8") if spec_path.is_file() else ""
    tests = test_path.read_text(encoding="utf-8") if test_path.is_file() else ""
    body_cells = [x for x in extracted if x.get("table_row", -1) >= 2]
    body_texts = [x.get("text", "") for x in body_cells]
    return [
        ("inventory current revision matches the pinned e-Gov revision",
         bool(law and law.get("current_revision", {}).get("law_revision_id") == REVISION)),
        ("raw snapshot SHA-256 matches the committed pin",
         hashlib.sha256(raw_bytes).hexdigest() == RAW_SHA256),
        ("Article 1 exact sentence, normative unit and structural path match",
         bool(article_matches and task and task.get("text") == ARTICLE_TEXT
              and task.get("source_path") == ARTICLE_PATH and UNIT_ID in impl and ARTICLE_PATH in impl)),
        ("all 40 cell records match the raw appended table in row/column order",
         len(source_cells) == 40 and extracted == source_cells),
        ("all 36 body-cell strings are encoded in implementation and independent spec",
         len(body_cells) == 36 and all(x and x in impl and x in spec for x in body_texts)),
        ("model keeps the Okinawa office label exactly and records 12 table entries",
         "国税不服審判所沖縄事務所" in impl and "directoryEntries.length = 12" in tests),
        ("spec compares table entries and tests cover exact endpoints",
         "agreeDirectoryEntries" in spec and all(x in tests for x in ("札幌国税不服審判所", "沖縄事務所"))),
        ("scope and legal-review boundary remain explicit",
         all(x in impl for x in ("No legal correctness claim", "11 branches", "separate Okinawa"))),
    ]


def main() -> int:
    checks = audit()
    for label, ok in checks:
        print(f"{'PASS' if ok else 'FAIL'} {label}")
    return 0 if all(ok for _, ok in checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
