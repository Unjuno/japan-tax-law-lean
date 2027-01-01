#!/usr/bin/env python3
"""Exact-unit source audit for the residual-assets disclosure item."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW = "328M50000040011"
REV = "328M50000040011_20260901_506M60000040032"
UID = "NORM|ab14b30d5118739e78715eaf67f3e0efc869fbae7ef42ecbfccb14370e013833"
RAW = "data/raw/328M50000040011_20260901_506M60000040032.law.json"
SHA = "d93f1c0211998c35e8acbc78620fe736df6b53d3b289ac1ee903a9b8b4543e3b"
PIN = "data/TRANSCRIPTION_PINS/AlcoholAssociationResidualAssetsDisclosure.json"
MODULE = "AlcoholAssociationResidualAssetsDisclosure"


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
    review = (REPO / "docs/adversarial/reviews-alcohol-association-residual-assets-disclosure.md").read_text()
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text()
    return [
        ("inventory identifies one current enforced revision", len(laws) == 1
         and current.get("law_revision_id") == REV
         and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw source SHA-256 matches", hashlib.sha256((REPO / RAW).read_bytes()).hexdigest() == SHA),
        ("queue unit matches pin path/text/kind", len(units) == 1
         and units[0].get("source_path") == pin.get("source_path")
         and units[0].get("text") == text and units[0].get("kind") == "CONDITION"),
        ("pin binds the exact normative id and coordinates", pin.get("normative_id") == UID
         and pin.get("source_sha256") == SHA and pin.get("article") == "10_3"
         and pin.get("paragraph") == "1" and pin.get("item") == "3"),
        ("implementation preserves conditional Option fields and signed subtraction",
         all(token in impl for token in ("paidTaxAmount : Option Nat", "postTaxProperty : Option Int",
             "paidTax.map", "(residualProperty : Int) - (tax : Int)"))),
        ("independent spec does not import the implementation",
         "def specDisclose" in spec and f"import JapanTaxLaw.{MODULE}" not in spec),
        ("tests cover none, positive payment, subtraction, and impl/spec agreement",
         all(token in tests for token in ("disclose 120 none", "disclose 120 (some 25)",
             "disclose 20 (some 25)", "disclose 0 none", "disclose 1 (some 1)",
             "implementation_agrees_with_spec"))),
        ("H/T/D/C/U review exists and legal review is pending",
         all(f"**{axis}**" in review for axis in "HTDCU") and "LEGAL_REVIEW_PENDING" in review),
        ("exact source registered in transcription audit", UID in trans
         and "AlcoholAssociationResidualAssetsDisclosure exact queue unit" in trans
         and text in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
