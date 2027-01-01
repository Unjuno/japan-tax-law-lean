#!/usr/bin/env python3
"""Exact-source and bounded-scope audit for 相続税法特例等法 art. 1."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW = "329AC0000000194"
REV = "329AC0000000194_20010106_411AC0000000160"
UID = "NORM|462dc73c83a68ff54507e8997b323eb4e6a09534fa5904f992b155750f60343b"
RAW = "data/raw/329AC0000000194_20010106_411AC0000000160.law.json"
SHA = "cd3c81115161fdcf265b6fcad96c06508b3c95552275c41cb38bb879b987b1db"
PIN = "data/TRANSCRIPTION_PINS/InheritanceTreatyPurposeAnchors.json"
MODULE = "InheritanceTreatyPurposeAnchors"
TEXT = "この法律は、遺産、相続及び贈与に対する租税に関する二重課税の回避及び脱税の防止のための日本国とアメリカ合衆国との間の条約（以下「日米相続税条約」という。）を実施するため、相続税法（昭和二十五年法律第七十三号）の特例その他必要な事項を定めるものとする。"


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text())
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW]
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [unit for unit in tq.build_tasks({"laws": laws})
             if unit.get("normative_id") == UID]
    pin = json.loads((REPO / PIN).read_text())
    impl = (REPO / f"JapanTaxLaw/{MODULE}.lean").read_text()
    spec = (REPO / f"JapanTaxLaw/{MODULE}Spec.lean").read_text()
    spec_body = (spec.split("def specIsStatedPurposeAnchor", 1)[1]
                 .split("theorem classifier_agrees_with_spec", 1)[0]
                 if "def specIsStatedPurposeAnchor" in spec else "")
    tests = (REPO / f"JapanTaxLaw/{MODULE}Tests.lean").read_text()
    review = (REPO / f"docs/adversarial/reviews-{MODULE}.md").read_text()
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
        ("implementation names the three textual purpose anchors and limits scope",
         all(x in impl for x in ("treatyImplementation",
             "inheritanceTaxActSpecialProvisions", "otherNecessaryMatters",
             "not an exhaustive set"))),
        ("independent proposition is distinct from the Boolean implementation",
         bool(spec_body) and "isStatedPurposeAnchor" not in spec_body
         and "anchor = .treatyImplementation" in spec_body),
        ("tests cover all three labels, inventory, and universal correspondence",
         all(x in tests for x in (".treatyImplementation",
             ".inheritanceTaxActSpecialProvisions", ".otherNecessaryMatters",
             "classifier_agrees_with_spec", "statedPurposeAnchors.length = 3"))),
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
