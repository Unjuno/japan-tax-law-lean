#!/usr/bin/env python3
"""Exact-unit source and bounded-scope audit for Customs Tariff Act art. 1(1)."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW = "143AC0000000054"
REV = "143AC0000000054_20260601_508AC0000000005"
UID = "NORM|434331d3b8b6d97e7b0c124830e8e4933e64ef118e5b641db55eee3c0b9d68d1"
RAW = "data/raw/143AC0000000054_20260601_508AC0000000005.law.json"
SHA = "924a01d3014fd93ea50c6588d5a7ed414becef2ca806918081a18a6ef986ae9c"
PIN = "data/TRANSCRIPTION_PINS/CustomsTariffArt1SubjectMatter.json"
MODULE = "CustomsTariffArt1SubjectMatter"
TEXT = "この法律は、関税の税率、関税を課する場合における課税標準及び関税の減免その他関税制度について定めるものとする。"


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text())
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW]
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [unit for unit in tq.build_tasks({"laws": laws})
             if unit.get("normative_id") == UID]
    pin = json.loads((REPO / PIN).read_text())
    impl = (REPO / f"JapanTaxLaw/{MODULE}.lean").read_text()
    spec = (REPO / f"JapanTaxLaw/{MODULE}Spec.lean").read_text()
    spec_body = spec.split("def SpecIsStatedAnchor", 1)[1].split("theorem classifier_agrees_with_spec", 1)[0] if "def SpecIsStatedAnchor" in spec else ""
    tests = (REPO / f"JapanTaxLaw/{MODULE}Tests.lean").read_text()
    review = (REPO / "docs/adversarial/reviews-customs-tariff-art1-subject-matter.md").read_text()
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text()
    return [
        ("INVENTORY names the current enforced revision",
         len(laws) == 1 and current.get("law_revision_id") == REV
         and current.get("current_revision_status") == "CurrentEnforced"),
        ("pinned raw snapshot hash matches",
         hashlib.sha256((REPO / RAW).read_bytes()).hexdigest() == SHA),
        ("queue binds this normative id to the exact Article 1(1) sentence",
         len(units) == 1 and units[0].get("source_path") == pin.get("source_path")
         and units[0].get("text") == TEXT and units[0].get("kind") == "REFERENCE"),
        ("pin binds source text, id, article, paragraph, path and raw hash",
         pin.get("normative_id") == UID and pin.get("source_sha256") == SHA
         and pin.get("law_revision_id") == REV and pin.get("article") == "1"
         and pin.get("paragraph") == "1" and pin.get("source_text") == TEXT),
        ("implementation labels only the four textual anchors and limits scope",
         all(x in impl for x in ("tariffRate", "taxBase", "reliefOrReduction",
             "otherCustomsSystem", "not an exhaustive model"))),
        ("independent proposition is distinct from the Boolean implementation",
         bool(spec_body) and "isStatedAnchor" not in spec_body
         and "subject = .tariffRate" in spec_body),
        ("tests cover four labels and the universal correspondence",
         all(x in tests for x in (".tariffRate", ".taxBase", ".reliefOrReduction",
             ".otherCustomsSystem", "classifier_agrees_with_spec"))),
        ("challenge review records H/T/D/C/U and keeps legal review pending",
         all(f"**{axis}**" in review for axis in "HTDCU")
         and "LEGAL_REVIEW_PENDING" in review),
        ("exact id and source needle are registered in transcription audit",
         UID in trans and f"{MODULE} exact queue unit" in trans and TEXT in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
