#!/usr/bin/env python3
"""Exact-unit source and model-scope audit for Customs Tariff Act art. 9(8)(一)."""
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
UID = "NORM|c3f5d22aad5ef36addde222444b779649034e7378ed223b90f1f1ce23e523e8a"
RAW = "data/raw/143AC0000000054_20260601_508AC0000000005.law.json"
SHA = "924a01d3014fd93ea50c6588d5a7ed414becef2ca806918081a18a6ef986ae9c"
PIN = "data/TRANSCRIPTION_PINS/CustomsTariffArt9Para8AdditionalDutyCap.json"
MODULE = "CustomsTariffArt9Para8AdditionalDutyCap"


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
    review = (REPO / "docs/adversarial/reviews-customs-tariff-art9-para8-additional-duty-cap.md").read_text()
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text()
    return [
        ("inventory has the current enforced revision",
         len(laws) == 1 and current.get("law_revision_id") == REV
         and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot SHA-256 matches", hashlib.sha256((REPO / RAW).read_bytes()).hexdigest() == SHA),
        ("queue unit matches exact source path/text/kind", len(units) == 1
         and units[0].get("source_path") == pin.get("source_path")
         and units[0].get("text") == text and units[0].get("kind") == "PRESUMPTION"),
        ("pin binds exact id and coordinates", pin.get("normative_id") == UID
         and pin.get("source_sha256") == SHA and pin.get("article") == "9"
         and pin.get("paragraph") == "8" and pin.get("item") == "1" and len(text) == 210),
        ("implementation uses signed residual without zero flooring",
         "def capResidual" in impl and "def withinResidualCap" in impl
         and "domesticWholesale" in impl and "tableDuty" in impl and "max 0" not in impl),
        ("independent spec is separate and states the summed-price inequality",
         "def specAdditionalDutyAllowed" in spec
         and "import JapanTaxLaw.CustomsTariffArt9Para8AdditionalDutyCap" not in spec
         and "extra + ordinary + wholesale ≤ taxable" in " ".join(spec.split())),
        ("tests cover cap boundary, zero and negative residual plus universal bridge",
         all(token in tests for token in ("withinResidualCap 30", "withinResidualCap 31",
             "capResidual 1000 950 70 = -20", "implementation_agrees_with_independent_spec"))),
        ("H/T/D/C/U review is present and legal review stays pending",
         all(f"**{axis}**" in review for axis in "HTDCU") and "LEGAL_REVIEW_PENDING" in review),
        ("exact normative id and source needles registered in transcription audit",
         UID in trans and "CustomsTariffArt9Para8AdditionalDutyCap exact queue unit" in trans
         and "適正と推定される卸売価格" in trans and "以下の関税を課すること" in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
