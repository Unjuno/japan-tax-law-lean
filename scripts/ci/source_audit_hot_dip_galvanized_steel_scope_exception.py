#!/usr/bin/env python3
"""Exact-unit source and scope audit for the hot-dip galvanized steel branch."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW = "508CO0000000254"
REV = "508CO0000000254_20260808_000000000000000"
UID = "NORM|1be7d7e200882d1e5b33e396e9177c98d086cf3a5552f4abcb2515d32670cda5"
RAW = "data/raw/508CO0000000254_20260808_000000000000000.law.json"
SHA = "aed868d547988eef85a4fe851b8e46bb92ea4b237502c20e76a702a1232e72b0"
PIN = "data/TRANSCRIPTION_PINS/HotDipGalvanizedSteelScopeException.json"
MODULE = "HotDipGalvanizedSteelScopeException"


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text())
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW]
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [unit for unit in tq.build_tasks({"laws": laws})
             if unit.get("normative_id") == UID]
    pin = json.loads((REPO / PIN).read_text())
    text = pin.get("source_text", "")
    impl = (REPO / f"JapanTaxLaw/{MODULE}.lean").read_text()
    spec = (REPO / f"JapanTaxLaw/{MODULE}Spec.lean").read_text()
    tests = (REPO / f"JapanTaxLaw/{MODULE}Tests.lean").read_text()
    review = (REPO / "docs/adversarial/reviews-hot-dip-galvanized-steel-scope-exception.md").read_text()
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text()
    return [
        ("inventory has one current enforced revision",
         len(laws) == 1 and current.get("law_revision_id") == REV
         and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw law snapshot SHA-256 matches", hashlib.sha256((REPO / RAW).read_bytes()).hexdigest() == SHA),
        ("queue unit has exact path/text/kind", len(units) == 1
         and units[0].get("source_path") == pin.get("source_path")
         and units[0].get("text") == text and units[0].get("kind") == "EXCEPTION"),
        ("pin binds exact normative id and coordinates", pin.get("normative_id") == UID
         and pin.get("source_sha256") == SHA and pin.get("article") == "1"
         and pin.get("paragraph") == "1" and pin.get("item") == "1"
         and pin.get("subitem") == "2" and len(text) == 277),
        ("implementation preserves tariff-heading OR, chemistry OR, and exception exclusion",
         all(token in impl for token in ("heading7225_92 || heading7226_99",
             "atLeastThreshold boron", "atLeastThreshold manganese",
             "atLeastThreshold titanium", "!excludedByListedSubitems"))),
        ("implementation requires the other-elements condition and keeps threshold inputs external",
         "otherElementsBelowNoteThresholds" in impl and "numerator denominator" in impl),
        ("independent specification defines its own gate and has no implementation import",
         "def specBranch" in spec and "import JapanTaxLaw.HotDipGalvanizedSteelScopeException" not in spec),
        ("kernel tests cover inclusive ratio and every structural gate",
         all(token in tests for token in ("atLeastThreshold 10 100", "atLeastThreshold 9 100",
             "atLeastThreshold 1 10", "listedException", "agreesWithSpec"))),
        ("adversarial review records H/T/D/C/U and pending legal review",
         all(f"**{axis}**" in review for axis in "HTDCU")
         and "LEGAL_REVIEW_PENDING" in review),
        ("exact unit registered in transcription audit", UID in trans and all(fragment in trans for fragment in (
            "法の別表第七二二五・九二号又は第七二二六・九九号に掲げる物品のうち溶融亜鉛めっきをしたもの",
            "ほう素、マンガン又はチタンのいずれかの含有量が当該母材の全重量に対して",
            "ほう素、マンガン及びチタン以外の元素の含有量が当該母材の全重量に対して"))),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
