#!/usr/bin/env python3
"""Exact source audit for the welded-joint antidumping document duty."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq

LAW_ID = "429CO0000000324"
REVISION = "429CO0000000324_20180331_430CO0000000121"
UID = "NORM|11e022c2618e1d4b13096ce2868694db3056fd99b0dfdfda59ba45f9a561d9d0"
RAW = "data/raw/429CO0000000324_20180331_430CO0000000121.law.json"
SHA = "6c7bc7c349795ae73875b2f6b5cdf1eff0f9aba8aaa9aa650d8b2a63c7dcd3db"
SOURCE_PATH = ("LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/"
               "Paragraph#3/ParagraphSentence/Sentence#1")
EXACT = (
    "大韓民国を原産地とする炭素鋼製突合せ溶接式継手又は保税工場若しくは総合保税地域において行われた"
    "大韓民国を原産地とする炭素鋼製突合せ溶接式継手を原料の一部とする製造による製品である外国貨物を"
    "輸入しようとする者は、当該炭素鋼製突合せ溶接式継手の生産者の作成した当該炭素鋼製突合せ溶接式継手の"
    "生産を証する書類その他税率の適用のために必要な書類を税関長に提出しなければならない。"
)


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    raw_bytes = (REPO / RAW).read_bytes()
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    impl = (REPO / "JapanTaxLaw/WeldedJointDocumentSubmission.lean").read_text(encoding="utf-8")
    spec = (REPO / "JapanTaxLaw/WeldedJointDocumentSubmissionSpec.lean").read_text(encoding="utf-8")
    tests = (REPO / "JapanTaxLaw/WeldedJointDocumentSubmissionTests.lean").read_text(encoding="utf-8")
    doc = (REPO / "docs/UNIT_WELDED_JOINT_DOCUMENT_SUBMISSION.md").read_text(encoding="utf-8")
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text(encoding="utf-8")
    return [
        ("inventory current enforced revision matches", len(laws) == 1 and current.get("law_revision_id") == REVISION and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw source SHA-256 matches", hashlib.sha256(raw_bytes).hexdigest() == SHA),
        ("exact normative id, path, type and text match", len(units) == 1 and units[0].get("source_path") == SOURCE_PATH and units[0].get("text") == EXACT and units[0].get("norm_type") == "EFFECT"),
        ("implementation requires three submitted document facts", all(s in impl for s in ("producerCertificate", "allOtherRateDocuments", "submittedToCustomsChief"))),
        ("spec is independent and universally bridged", "specCompliant" in spec and "agreeCompliant" in spec),
        ("tests exercise trigger and each missing-document boundary", all(s in tests for s in ("compliant false false false false", "compliant true false true true", "compliant true true false true", "compliant true true true false"))),
        ("unit doc keeps scope and legal-review status explicit", all(s in doc for s in ("caller-established", "LEGAL_REVIEW_PENDING"))),
        ("exact article sentence is registered for transcription", "WeldedJointDocumentSubmission.lean" in trans and EXACT in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
