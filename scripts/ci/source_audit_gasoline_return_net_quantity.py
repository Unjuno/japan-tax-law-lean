#!/usr/bin/env python3
"""Exact-unit source audit for gasoline return net quantity, Article 11(4)(3)."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq

LAW_ID = "332CO0000000057"
REVISION = "332CO0000000057_20250401_507CO0000000006"
UID = "NORM|90a3e01acffef939617d08dce0f21a29d5c57eefb03f4ad37b275d17e3b3c42e"
RAW = "data/raw/332CO0000000057_20250401_507CO0000000006.law.json"
SHA = "ff4e72f733da35adde7e9000c9adbe50f1b6cd269cda90c407e7663f92d4802e"
SOURCE_PATH = (
    "LawBody[2]/MainProvision/MainProvision[21]/Article:11/Article#11/"
    "Paragraph#4/Item#3/ItemSentence/Sentence#1"
)
EXACT = "第一号の数量から前号の数量を控除した数量"


def leaf_text(node):
    if isinstance(node, str):
        return node
    if isinstance(node, list):
        return "".join(leaf_text(x) for x in node)
    if isinstance(node, dict):
        return "".join(leaf_text(x) for x in node.get("children", []))
    return ""


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    if len(laws) != 1:
        return [("single inventory law", False)]

    source_file = REPO / RAW
    if not source_file.is_file():
        return [("raw source exists", False)]
    raw_bytes = source_file.read_bytes()
    raw = json.loads(raw_bytes)
    law = laws[0]
    current = law.get("current_revision", {})
    units = [
        unit for unit in tq.build_tasks({"laws": laws})
        if unit.get("normative_id") == UID
    ]

    body = raw["law_full_text"]["children"][1]["children"]
    main = next((node for node in body if node.get("tag") == "MainProvision"), {})
    article = next((
        node for node in main.get("children", [])
        if node.get("tag") == "Article" and node.get("attr", {}).get("Num") == "11"
    ), {})
    paragraph = next((
        node for node in article.get("children", [])
        if node.get("tag") == "Paragraph" and node.get("attr", {}).get("Num") == "4"
    ), {})
    items = [node for node in paragraph.get("children", []) if node.get("tag") == "Item"]
    rows = {node.get("attr", {}).get("Num"): leaf_text(node) for node in items}
    impl = (REPO / "JapanTaxLaw/GasolineReturnNetQuantity.lean").read_text(encoding="utf-8")
    spec = (REPO / "JapanTaxLaw/GasolineReturnNetQuantitySpec.lean").read_text(encoding="utf-8")
    tests = (REPO / "JapanTaxLaw/GasolineReturnNetQuantityTests.lean").read_text(encoding="utf-8")
    doc = (REPO / "docs/UNIT_GASOLINE_RETURN_NET_QUANTITY.md").read_text(encoding="utf-8")
    transcription = (REPO / "scripts/ci/transcription_audit.py").read_text(encoding="utf-8")

    checks = [
        ("current enforced revision matches inventory",
         current.get("law_revision_id") == REVISION
         and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot hash is pinned", hashlib.sha256(raw_bytes).hexdigest() == SHA),
        ("exact normative id and coordinates",
         len(units) == 1 and units[0].get("normative_id") == UID
         and units[0].get("source_path") == SOURCE_PATH),
        ("items 1 and 2 establish the referenced quantities",
         "当該揮発油の数量" in rows.get("1", "")
         and "百分の一・三五に相当する数量" in rows.get("2", "")),
        ("item 3 exact text is subtraction", rows.get("3", "").endswith(EXACT)),
        ("implementation exposes bounded subtraction and precondition",
         "originalQuantity - deductedQuantity" in impl
         and "deductedQuantity ≤ originalQuantity" in impl),
        ("spec independently states exact subtraction",
         "quantityInItemOne - quantityInItemTwo" in spec),
        ("tests cover equal, zero, bounded and result arithmetic",
         all(marker in tests for marker in (
             "netQuantity 135 135", "netQuantity 0 1",
             "netQuantity 10000 135", "netQuantity 1000 13",
         ))),
        ("documentation bounds omitted legal and evidentiary questions",
         all(marker in doc for marker in (
             "1.35% derivation", "refund eligibility",
             "LEGAL_REVIEW_PENDING", "caller-supplied inputs",
         ))),
        ("registered transcription audit names the exact module and clause",
         "GasolineReturnNetQuantity.lean" in transcription
         and EXACT in transcription),
    ]
    return checks


if __name__ == "__main__":
    results = audit()
    for label, passed in results:
        print(("PASS " if passed else "FAIL ") + label)
    raise SystemExit(0 if all(passed for _, passed in results) else 1)
