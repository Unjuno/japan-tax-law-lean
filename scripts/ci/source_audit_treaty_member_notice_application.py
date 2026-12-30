#!/usr/bin/env python3
"""Exact-unit source/model audit for TreatyMemberNoticeApplication art.2(4)."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq

LAW_ID = "416M60000040025"
REVISION = "416M60000040025_20250401_507M60000040034"
UID = "NORM|0c5bbb344cb4d605c413e96fc5521b0532958d99ae7cc3a70be1e4c45844fb23"
RAW = "data/raw/416M60000040025_20250401_507M60000040034.law.json"
SHA = "ce66d8c6a16c9f26444f98cb3b69bc1057ceadbe353554dbaed311a8970077ae"
PIN = "data/TRANSCRIPTION_PINS/TreatyMemberNoticeApplication.json"


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    raw_bytes = (REPO / RAW).read_bytes()
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    pin = json.loads((REPO / PIN).read_text(encoding="utf-8"))
    impl = (REPO / "JapanTaxLaw/TreatyMemberNoticeApplication.lean").read_text(encoding="utf-8")
    spec = (REPO / "JapanTaxLaw/TreatyMemberNoticeApplicationSpec.lean").read_text(encoding="utf-8")
    tests = (REPO / "JapanTaxLaw/TreatyMemberNoticeApplicationTests.lean").read_text(encoding="utf-8")
    doc = (REPO / "docs/UNIT_TREATY_MEMBER_NOTICE_APPLICATION_2_4.md").read_text(encoding="utf-8")
    adversarial = (REPO / "docs/ADVERSARIAL_TREATY_MEMBER_NOTICE_APPLICATION.md").read_text(encoding="utf-8")
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text(encoding="utf-8")
    exact = pin.get("source_text", "")
    return [
        ("current enforced law, revision and title match", len(laws) == 1 and current.get("law_title") == "租税条約等の実施に伴う所得税法、法人税法及び地方税法の特例等に関する法律に基づく租税条約に基づく認定に関する省令" and current.get("law_revision_id") == REVISION and current.get("current_revision_status") == "CurrentEnforced"),
        ("pinned raw SHA-256 matches", hashlib.sha256(raw_bytes).hexdigest() == SHA),
        ("exact queue unit id, path, text and classification match", len(units) == 1 and units[0].get("source_path") == pin.get("source_path") and units[0].get("text") == exact and units[0].get("kind") == "REFERENCE" and units[0].get("decomposed") is True),
        ("pin binds the exact current unit", pin.get("normative_id") == UID and pin.get("law_id") == LAW_ID and pin.get("revision") == REVISION and pin.get("source_sha256") == SHA and len(exact) == 444),
        ("implementation requires covered member and complete notices", "facts.coveredMember && facts.notifiedByEveryOtherMember" in impl and "facts.ownMatters, facts.mattersNotifiedByOthers" in impl),
        ("independent Prop specification and universal bridges exist", "specPermission" in spec and "agreePermission" in spec and "agreeDisclosure" in spec),
        ("tests cover both permissions and disclosure payloads", all(s in tests for s in ("⟨true, true", "⟨true, false", "⟨false, true", "agreeDisclosure", "agreePermission"))),
        ("scope document and adversarial H/T/D/C/U preserve review boundary", UID in doc and "LEGAL_REVIEW_PENDING" in doc and all(f"**{x}**" in adversarial for x in "HTDCU")),
        ("exact source sentence is registered for transcription audit", "TreatyMemberNoticeApplication exact queue unit" in trans and exact in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, passed in checks:
        print(("PASS " if passed else "FAIL ") + label)
    raise SystemExit(0 if all(passed for _, passed in checks) else 1)
