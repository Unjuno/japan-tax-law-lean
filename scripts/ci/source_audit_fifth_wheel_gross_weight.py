#!/usr/bin/env python3
"""Pinned source audit for Auto Weight Tax Order art. 5(1) arithmetic slice."""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "scripts/ci"))
import task_queue as tq  # noqa: E402

LAW_ID = "346CO0000000275"
REVISION = "346CO0000000275_20230101_504CO0000000195"
RAW_REL = f"data/raw/{REVISION}.law.json"
RAW_SHA256 = "6524c51f4b415cae58173ba03786579f38754245b8abcaa38c754c7b395e1c26"
UNIT_ID = "NORM|e793442266061792ae29f7d03fc7f6faf2411db2a225e54af596fd94ca5d2c95"
UNIT_PATH = "LawBody[2]/MainProvision/MainProvision[4]/Article:5/Article#5/Paragraph#1/ParagraphSentence/Sentence#1"
UNIT_TEXT = "引自動車にあつてはその自動車検査証に記録される車両総重量から第五輪荷重を控除し"
FULL_SENTENCE = "牽けん引自動車（その自動車検査証において第五輪荷重が最大積載量と一致するものに限る。）及び被牽けん引自動車（その自動車検査証において当該牽けん引自動車のみにより牽けん引されるものであることが明らかにされるものに限る。）の車両総重量は、当該牽けん引自動車にあつてはその自動車検査証に記録される車両総重量から第五輪荷重を控除し牽けん引重量を加えた重量とし、当該被牽けん引自動車にあつてはないものとする。"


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
    raw_bytes = raw_path.read_bytes() if raw_path.is_file() else b""
    raw = json.loads(raw_bytes) if raw_bytes else {}
    articles = [x for x in walk(raw.get("law_full_text"))
                if x.get("tag") == "Article" and str((x.get("attr") or {}).get("Num", "")) == "5"]
    sentence_nodes = [x for x in walk(articles[0]) if x.get("tag") == "Sentence"] if len(articles) == 1 else []
    sentence = next((x for x in sentence_nodes if x.get("attr", {}).get("Num") == "1"), {})
    impl = (REPO / "JapanTaxLaw/FifthWheelGrossWeight.lean").read_text(encoding="utf-8")
    spec = (REPO / "JapanTaxLaw/FifthWheelGrossWeightSpec.lean").read_text(encoding="utf-8")
    tests = (REPO / "JapanTaxLaw/FifthWheelGrossWeightTests.lean").read_text(encoding="utf-8")
    review_path = REPO / "docs/adversarial/reviews-fifth-wheel-gross-weight.md"
    review = review_path.read_text(encoding="utf-8") if review_path.is_file() else ""
    return [
        ("inventory current revision is the pinned Cabinet Order revision",
         bool(law and law.get("current_revision", {}).get("law_revision_id") == REVISION)),
        ("raw snapshot SHA-256 matches its pin",
         bool(raw_bytes) and hashlib.sha256(raw_bytes).hexdigest() == RAW_SHA256),
        ("normative queue unit, exact fragment, and structural path match",
         bool(task and task.get("text") == UNIT_TEXT and task.get("source_path") == UNIT_PATH
              and task.get("source_sha256") == RAW_SHA256)),
        ("Article 5(1) complete source sentence matches the pinned text",
         flat(sentence) == FULL_SENTENCE),
        ("implementation identifies the correct law and scoped arithmetic",
         all(s in impl for s in ("自動車重量税法施行令 art.5(1)", "recorded - fifthWheel", "NOT MODELLED"))),
        ("independent spec and kernel tests cover subtract-then-add boundary cases",
         "if fifthWheel <= recorded" in spec and "agreeGrossWeight" in spec
         and all(s in tests for s in ("grossWeight 10000 3000 2000", "grossWeight 10000 12000 2000"))),
        ("adversarial review preserves conditional and human-review limits",
         all(s in review for s in ("LEGAL_REVIEW_PENDING", "最大積載量", "被牽引自動車", "NOT FULLY_VERIFIED"))),
    ]


def main() -> int:
    checks = audit()
    for label, ok in checks:
        print(f"{'PASS' if ok else 'FAIL'} {label}")
    return 0 if all(ok for _, ok in checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
