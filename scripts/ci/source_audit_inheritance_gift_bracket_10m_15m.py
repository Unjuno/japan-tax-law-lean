#!/usr/bin/env python3
"""Exact-source audit for 相続税法 art.21_7(1)'s ¥10M–¥15M bracket."""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402
from source_correspondence import kanji_number  # noqa: E402

LAW_ID = "325AC0000000073"
REVISION = "325AC0000000073_20260401_506AC0000000008"
NORMATIVE_ID = "NORM|ea52192b370dfc9fb140a8fd3bce79fc75c7f620238385eeaff1a960ed9db653"
RAW_REL = "data/raw/325AC0000000073_20260401_506AC0000000008.law.json"
RAW_SHA256 = "c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7"
SOURCE_PATH = (
    "LawBody[3]/MainProvision/MainProvision[1]/Article:21_7/Article#21_7/"
    "Paragraph#1/TableStruct/Table/TableRow/TableColumn/Sentence#1"
)
QUOTE = "千万円を超え千五百万円以下の金額"
IMPL = REPO / "JapanTaxLaw/InheritanceGiftTaxRateBracket10M15M.lean"
SPEC = REPO / "JapanTaxLaw/InheritanceGiftTaxRateBracket10M15MSpec.lean"
TESTS = REPO / "JapanTaxLaw/InheritanceGiftTaxRateBracket10M15MTests.lean"
DOC = REPO / "docs/UNIT_INHERITANCE_GIFT_BRACKET_10M_15M.md"
ADVERSARIAL = REPO / "docs/ADVERSARIAL_InheritanceGiftTaxRateBracket10M15M.md"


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
        if node.get("tag") == "Article" and str((node.get("attr") or {}).get("Num", "")) == "21_7":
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
        return [("pinned current law snapshot exists", False)]
    raw_bytes = raw_path.read_bytes()
    raw = json.loads(raw_bytes)
    law = laws[0] if len(laws) == 1 else {}
    tasks = [t for t in tq.build_tasks({"laws": [law]})
             if t.get("normative_id") == NORMATIVE_ID] if law else []
    task = tasks[0] if len(tasks) == 1 else {}
    articles = find_articles(raw.get("law_full_text"))
    article_text = flat(articles[0]) if len(articles) == 1 else ""
    whole_law_text = flat(raw.get("law_full_text"))
    impl, spec, tests, doc, adversarial = (
        p.read_text(encoding="utf-8") for p in (IMPL, SPEC, TESTS, DOC, ADVERSARIAL)
    )
    rev = law.get("current_revision", {})
    snap = law.get("raw_snapshot", {})
    checks = [
        ("inventory identity and current revision match",
         len(laws) == 1 and rev.get("law_revision_id") == REVISION
         and rev.get("law_title") == "相続税法"
         and law.get("law_num") == "昭和二十五年法律第七十三号"),
        ("raw snapshot SHA-256 matches inventory and pinned digest",
         hashlib.sha256(raw_bytes).hexdigest() == RAW_SHA256
         and snap.get("source_sha256", "").lower() == RAW_SHA256),
        ("normative id resolves exact Article 21-7 paragraph 1 table cell",
         len(tasks) == 1 and task.get("text") == QUOTE
         and task.get("source_path") == SOURCE_PATH
         and task.get("article") == "21_7" and task.get("paragraph") == "1"
         and task.get("kind") == "CONDITION"),
        ("pinned table phrase occurs once in Article 21-7 and whole law",
         len(articles) == 1 and article_text.count(QUOTE) == 1
         and whole_law_text.count(QUOTE) == 1),
        ("independent kanji decoding gives 10M exclusive and 15M inclusive",
         kanji_number("千万") == 10_000_000
         and kanji_number("千五百万") == 15_000_000
         and "を超え" in QUOTE and "以下" in QUOTE),
        ("implementation constants and predicates match the exact clause",
         "lowerExclusiveYen : Money := 10_000_000" in impl
         and "upperInclusiveYen : Money := 15_000_000" in impl
         and "lowerExclusiveYen < amount ∧ amount ≤ upperInclusiveYen" in impl
         and NORMATIVE_ID in impl and QUOTE in impl),
        ("independent specification is separately formulated and universally proved",
         "specLowerBoundaryYen : Money := 10_000_000" in spec
         and "specUpperBoundaryYen : Money := 15_000_000" in spec
         and "Nat.succ specLowerBoundaryYen ≤ amount ∧ amount ≤ specUpperBoundaryYen" in spec
         and "lowerExclusiveYen" not in spec.split("def specInBracket", 1)[-1].split("theorem", 1)[0]
         and "upperInclusiveYen" not in spec.split("def specInBracket", 1)[-1].split("theorem", 1)[0]
         and "theorem agree_in_bracket" in spec
         and "specInBracket amount" in spec
         and "sorry" not in spec and "axiom " not in spec),
        ("kernel examples cover both sides of both bracket boundaries",
         all(s in tests for s in ("decide (10_000_000 < 10_000_000 ∧ 10_000_000 ≤ 15_000_000) = false",
                                  "decide (10_000_000 < 9_999_999 ∧ 9_999_999 ≤ 15_000_000) = false",
                                  "decide (10_000_000 < 10_000_001 ∧ 10_000_001 ≤ 15_000_000) = true",
                                  "decide (10_000_000 < 15_000_000 ∧ 15_000_000 ≤ 15_000_000) = true",
                                  "decide (10_000_000 < 15_000_001 ∧ 15_000_001 ≤ 15_000_000) = false",
                                  "agree_in_bracket a"))),
        ("unit note records exact source path, bounded scope and pending legal review",
         SOURCE_PATH in doc and NORMATIVE_ID in doc and "LEGAL_REVIEW_PENDING" in doc
         and "only the bracket interval" in doc.lower()
         and "human legal review" in doc.lower()),
        ("independent adversarial review records uncertainty and no legal-completeness claim",
         "NO CONCRETE FINDINGS" in adversarial
         and "LEGAL_REVIEW_PENDING" in adversarial
         and "no legal correctness claim" in adversarial.lower()),
    ]
    return checks


def main() -> int:
    checks = audit()
    for label, ok in checks:
        print(f"{'PASS' if ok else 'FAIL'} {label}")
    return 0 if all(ok for _, ok in checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
