#!/usr/bin/env python3
"""Exact source audit for the National Tax Act Article 66(3) surtax slice."""
from __future__ import annotations

import hashlib
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW_ID = "337AC0000000066"
REVISION = "337AC0000000066_20261101_507AC0000000013"
NORMATIVE_ID = "NORM|4d079f4f8f01db3312c78e81e458245b272c0c68499a3ea4040bab2a4c2eb644"
RAW_REL = f"data/raw/{REVISION}.law.json"
RAW_SHA256 = "6f8b43e168652d228066cda3389a3bf6823900a9268e6bf97297cb6b25189dee"
IMPL = REPO / "JapanTaxLaw/UnfiledReturnSurtaxArt66Para3.lean"
SPEC = REPO / "JapanTaxLaw/UnfiledReturnSurtaxArt66Para3Spec.lean"
TESTS = REPO / "JapanTaxLaw/UnfiledReturnSurtaxArt66Para3Tests.lean"
PIN = REPO / "data/TRANSCRIPTION_PINS/UnfiledReturnSurtaxArt66Para3.json"
REVIEW = REPO / "docs/adversarial/reviews-unfiled-return-surtax-art66-para3.md"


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
    revision = law.get("current_revision", {})
    snapshot = law.get("raw_snapshot", {})
    tasks = [t for t in tq.build_tasks({"laws": [law]})
             if t.get("normative_id") == NORMATIVE_ID] if law else []
    task = tasks[0] if len(tasks) == 1 else {}
    full = raw.get("law_full_text")
    articles = find_nodes(full, "Article", "66")
    article_text = flat(articles[0]) if len(articles) == 1 else ""
    paragraphs = find_nodes(articles[0], "Paragraph", "3") if len(articles) == 1 else []
    para_text = flat(paragraphs[0]) if len(paragraphs) == 1 else ""
    pin = json.loads(PIN.read_text(encoding="utf-8"))
    impl, spec, tests = (p.read_text(encoding="utf-8") for p in (IMPL, SPEC, TESTS))
    impl_compact = re.sub(r"\s+", " ", impl)
    spec_defs = re.findall(r"(?ms)^def (spec\w+).*?(?=^\n|^theorem)", spec)
    review = REVIEW.read_text(encoding="utf-8")
    needs = pin.get("needles", [])
    checks = [
        ("inventory law and enforced revision match",
         len(laws) == 1 and revision.get("law_revision_id") == REVISION
         and revision.get("law_title") == "国税通則法"),
        ("pinned bytes match inventory digest and fixed digest",
         hashlib.sha256(raw_bytes).hexdigest() == RAW_SHA256
         and snapshot.get("source_sha256", "").lower() == RAW_SHA256),
        ("normative ID resolves Article 66 paragraph 3 and its source path",
         len(tasks) == 1 and task.get("law_id") == LAW_ID
         and task.get("article") == "66" and task.get("paragraph") == "3"
         and task.get("source_path", "").endswith("Article#66/Paragraph#3/ParagraphSentence/Sentence#1")
         and task.get("kind") == "EXCEPTION"),
        ("article and paragraph are uniquely located in pinned XML",
         len(articles) == 1 and len(paragraphs) == 1
         and bool(para_text) and para_text in article_text),
        ("transcription pin binds exact normative unit and all scoped phrases",
         pin.get("normative_id") == NORMATIVE_ID and pin.get("law_id") == LAW_ID
         and len(needs) == 7 and all(para_text.count(x) == 1 for x in needs)),
        ("implementation pins law, revision, article, and models three progressive rates",
         all(x in impl_compact for x in ("Law id: " + LAW_ID, "Revision: " + REVISION,
                                  "Statutory article: 第六十六条 第三項",
                                  "def firstCap : Nat := 500000", "def secondCap : Nat := 3000000",
                                  "if reduced then 10 else 15", "if reduced then 15 else 20",
                                  "if reduced then 25 else 30",
                                  "weighted adjustedCumulative reduced - weighted cumulativePaid reduced"))),
        ("independent spec defines kanji-derived slices and rates without implementation definitions",
         all(x in spec for x in ("def specFirstCap : Nat := 5 * 10 * 10 * 10 * 10 * 10",
                                 "def specSecondCap : Nat := 3 * 100 * 10 * 10 * 10 * 10",
                                 "def specSlice", "def specBaseRate", "def specRate",
                                 "def specWeighted", "def specSurtax", "spec_caps_verified",
                                 "agrees_slices", "agrees_rates", "agrees_surtax"))
         and all(not re.search(r"\b" + token + r"\b", definition)
                 for definition in spec_defs
                 for token in ("firstCap", "secondCap", "slice1", "slice2", "slice3",
                               "rate1", "rate2", "rate3", "weighted", "surtax"))
         and "sorry" not in spec and "axiom " not in spec),
        ("tests cover strict 3,000,000 threshold, bracket edges, reduced rates, subtraction, and universal bridge",
         all(x in tests for x in ("applies 3000000 = false", "applies 3000001 = true",
                                   "slices_partition", "rates_drop_five", "surtax 4000000 1000000 false = 700000",
                                   "agrees_surtax t p r"))),
        ("adversarial review records disputed modeling boundaries and pending legal review",
         all(x in review for x in ("independent re-extraction", "三百万円", "LEGAL_REVIEW_PENDING",
                                    "caller-established", "Integer-yen truncation"))),
    ]
    return checks


def main() -> int:
    checks = audit()
    for label, ok in checks:
        print(f"{'PASS' if ok else 'FAIL'} {label}")
    return 0 if all(ok for _, ok in checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
