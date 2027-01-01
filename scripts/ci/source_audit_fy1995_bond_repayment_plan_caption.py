#!/usr/bin/env python3
"""Exact source audit for the FY1995 bond law Article 3 caption unit."""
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
UID = "NORM|11b384f61140b1ae67fc7d53b04726c88d4ccd9f3c9098be84e48132472acdc4"
RAW = "data/raw/408AC0000000002_19960223_000000000000000.law.json"
SHA = "3ff89a7a62e99caa577bf83a447ae1836cdbbcfc778caf6686316921fef52a5f"
PIN = "data/TRANSCRIPTION_PINS/FY1995BondRepaymentPlanCaption.json"
PATH = "LawBody[1]/MainProvision/MainProvision[2]/Article:3/Article#3/ArticleCaption"
TEXT = "（償還計画の国会への提出）"
MODULE = "FY1995BondRepaymentPlanCaption"


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text())
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW]
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    pin = json.loads((REPO / PIN).read_text())
    raw_bytes = (REPO / RAW).read_bytes()
    raw = json.loads(raw_bytes)
    impl = (REPO / f"JapanTaxLaw/{MODULE}.lean").read_text()
    spec = (REPO / f"JapanTaxLaw/{MODULE}Spec.lean").read_text()
    tests = (REPO / f"JapanTaxLaw/{MODULE}Tests.lean").read_text()
    review = (REPO / "docs/adversarial/reviews-fy1995-bond-repayment-plan-caption.md").read_text()
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text()

    body = [n for n in raw["law_full_text"]["children"] if n.get("tag") == "LawBody"]
    mains = [n for n in body[0]["children"] if n.get("tag") == "MainProvision"]
    articles = [n for n in mains[0]["children"] if n.get("tag") == "Article" and n.get("attr", {}).get("Num") == "3"]
    captions = [n for n in articles[0]["children"] if n.get("tag") == "ArticleCaption"]
    exact = "".join(str(x) for x in captions[0]["children"])

    return [
        ("current enforced inventory revision", len(laws) == 1 and current.get("law_revision_id") == REV and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot digest", hashlib.sha256(raw_bytes).hexdigest() == SHA and laws[0]["raw_snapshot"]["source_sha256"].lower() == SHA),
        ("exact Article 3 caption source", len(body) == 1 and len(mains) == 1 and len(articles) == 1 and len(captions) == 1 and exact == TEXT),
        ("queue unit exact id, kind, path, text, and no unresolved dependencies", len(units) == 1 and units[0].get("source_path") == PATH and units[0].get("text") == TEXT and units[0].get("kind") == "STRUCTURE" and not units[0].get("dependencies") and not units[0].get("unhandled_conditions")),
        ("pin binds law, revision, id, path, digest, and caption", pin.get("normative_id") == UID and pin.get("law_id") == LAW and pin.get("revision") == REV and pin.get("source_sha256") == SHA and pin.get("source_path") == PATH and pin.get("source_text") == TEXT and pin.get("kind") == "STRUCTURE"),
        ("implementation exactly classifies the pinned caption", 'def sourceText : String := "（償還計画の国会への提出）"' in impl and "def classify" in impl),
        ("independent specification restates exact caption", "import JapanTaxLaw" not in spec and "def specIsExactCaption" in spec and TEXT in spec),
        ("spec declares Article 3 and exact law revision", LAW in spec and REV in spec and "Article 3" in spec),
        ("tests prove exact, near misses, and correspondence", all(x in tests for x in ("exact_caption_classifies", "missing_parentheses_rejected", "different_heading_rejected", "implementation_spec_correspondence"))),
        ("adversarial H/T/D/C/U and pending legal review recorded", all(f"**{x}**" in review for x in "HTDCU") and "LEGAL_REVIEW_PENDING" in review),
        ("caption is registered in transcription audit", UID in trans and "FY1995BondRepaymentPlanCaption exact queue unit" in trans and TEXT in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
