#!/usr/bin/env python3
"""Pin and audit the bounded Article 3 submission-duty model."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW = "408AC0000000002"
REV = "408AC0000000002_19960223_000000000000000"
UID = "NORM|84c3f772f5456d45c183a655f8f67d00127548877f0f12959491910048d85efa"
RAW = "data/raw/408AC0000000002_19960223_000000000000000.law.json"
SHA = "3ff89a7a62e99caa577bf83a447ae1836cdbbcfc778caf6686316921fef52a5f"
PIN = "data/TRANSCRIPTION_PINS/FY1995BondRepaymentPlan.json"
TEXT = "政府は、第一条の議決を経ようとするときは、同条の公債の償還の計画を国会に提出しなければならない。"
PATH = "LawBody[1]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#1/ParagraphSentence/Sentence"
NAME = "FY1995BondRepaymentPlan"


def audit():
    inv = json.loads((REPO / "data/INVENTORY.json").read_text())
    laws = [x for x in inv["laws"] if x.get("law_id") == LAW]
    units = [x for x in tq.build_tasks({"laws": laws}) if x.get("normative_id") == UID]
    raw_bytes = (REPO / RAW).read_bytes()
    raw = json.loads(raw_bytes)
    pin = json.loads((REPO / PIN).read_text())
    impl = (REPO / f"JapanTaxLaw/{NAME}.lean").read_text()
    spec = (REPO / f"JapanTaxLaw/{NAME}Spec.lean").read_text()
    tests = (REPO / f"JapanTaxLaw/{NAME}Tests.lean").read_text()
    review = (REPO / "docs/adversarial/reviews-fy1995-bond-repayment-plan.md").read_text()
    independent = (REPO / "docs/INDEPENDENT_SOURCE_REVIEW.md").read_text()
    unit_doc = (REPO / "docs/UNIT_FY1995_BOND_REPAYMENT_PLAN.md").read_text()
    transcription = (REPO / "scripts/ci/transcription_audit.py").read_text()

    def flat(x):
        if isinstance(x, str): return x
        if isinstance(x, list): return "".join(flat(y) for y in x)
        if isinstance(x, dict): return "".join(flat(y) for y in x.get("children", []))
        return ""
    def walk(x):
        if isinstance(x, dict):
            if x.get("tag") == "Article" and x.get("attr", {}).get("Num") == "3":
                for p in x.get("children", []):
                    if isinstance(p, dict) and p.get("tag") == "Paragraph" and p.get("attr", {}).get("Num") == "1":
                        for ps in p.get("children", []):
                            if isinstance(ps, dict) and ps.get("tag") == "ParagraphSentence":
                                for s in ps.get("children", []):
                                    if isinstance(s, dict) and s.get("tag") == "Sentence": yield s
            for v in x.values(): yield from walk(v)
        elif isinstance(x, list):
            for v in x: yield from walk(v)
    sentences = [flat(n) for n in walk(raw["law_full_text"])]

    return [
        ("inventory binds the pinned current revision", len(laws) == 1 and laws[0]["current_revision"]["law_revision_id"] == REV),
        ("raw snapshot SHA-256 matches", hashlib.sha256(raw_bytes).hexdigest() == SHA and laws[0]["raw_snapshot"]["source_sha256"].lower() == SHA),
        ("raw Article 3 paragraph resolves exact sentence", TEXT in sentences),
        ("queue unit matches exact id, path, text and REFERENCE kind", len(units) == 1 and units[0].get("source_path") == PATH and units[0].get("text") == TEXT and units[0].get("kind") == "REFERENCE"),
        ("transcription pin matches source and digest", pin.get("normative_id") == UID and pin.get("law_id") == LAW and pin.get("revision") == REV and pin.get("source_sha256") == SHA and pin.get("source_path") == PATH and pin.get("source_text") == TEXT),
        ("implementation isolates the trigger condition", "mustSubmitRepaymentPlan" in impl and "seekingArticleOneResolution" in impl),
        ("independent spec imports no implementation", "import JapanTaxLaw.FY1995BondRepaymentPlan" not in spec and "specRequiresSubmission" in spec),
        ("tests check both trigger boundary outcomes and correspondence", all(x in tests for x in ("false", "true", "specRequiresSubmission"))),
        ("adversarial review records H/T/D/C/U and pending human review", all(f"**{x}**" in review for x in "HTDCU") and "LEGAL_REVIEW_PENDING" in review),
        ("independent source review and unit doc bind exact id", UID in independent and UID in unit_doc),
        ("transcription audit registers exact source sentence", "FY1995BondRepaymentPlan exact queue unit" in transcription and TEXT in transcription),
    ]


if __name__ == "__main__":
    checks = audit()
    for name, ok in checks: print(("PASS " if ok else "FAIL ") + name)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
