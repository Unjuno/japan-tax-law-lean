#!/usr/bin/env python3
"""Exact e-Gov source audit for the fixed asset rule's supplementary caption."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW = "328M50000002091"
REV = "328M50000002091_20240425_506M60000008045"
UID = "NORM|14210336e28b1434c0c5addbaca9f0a4d9735342fe10be09011167f8b00cdcfe"
RAW = "data/raw/328M50000002091_20240425_506M60000008045.law.json"
SHA = "01477ef593202dc3de1eca0b9470bfb914fc9091da6e95bb0b41a3da9fe3cde5"
PIN = "data/TRANSCRIPTION_PINS/FixedAssetEvalSupplementaryCaption.json"
PATH = "LawBody[18]/SupplProvision/SupplProvision[1]/Article:1/Article#1/ArticleCaption"
TEXT = "（施行期日）"
MODULE = "FixedAssetEvalSupplementaryCaption"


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
    review = (REPO / "docs/adversarial/reviews-fixed-asset-supplementary-caption.md").read_text()
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text()

    body = [n for n in raw["law_full_text"]["children"] if n.get("tag") == "LawBody"]
    supplements = [n for n in body[0]["children"] if n.get("tag") == "SupplProvision"]
    target = next(n for n in supplements
                  if n.get("attr", {}).get("AmendLawNum") == "昭和五七年三月三一日自治省令第九号")
    article_position = next(i for i, n in enumerate(body[0]["children"]) if n is target)
    articles = [n for n in target["children"] if n.get("tag") == "Article" and n.get("attr", {}).get("Num") == "1"]
    captions = [n for n in articles[0]["children"] if n.get("tag") == "ArticleCaption"]
    exact = "".join(str(x) for x in captions[0]["children"])

    return [
        ("current enforced inventory revision", len(laws) == 1 and current.get("law_revision_id") == REV and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot digest", hashlib.sha256(raw_bytes).hexdigest() == SHA and laws[0]["raw_snapshot"]["source_sha256"].lower() == SHA),
        ("exact nested ArticleCaption source and position", len(body) == 1 and article_position == 18 and len(articles) == 1 and len(captions) == 1 and exact == TEXT),
        ("queue unit exact id, kind, path, text, and no unresolved dependencies", len(units) == 1 and units[0].get("source_path") == PATH and units[0].get("text") == TEXT and units[0].get("kind") == "STRUCTURE" and not units[0].get("dependencies") and not units[0].get("unhandled_conditions")),
        ("pin binds law, revision, id, path, digest, and caption", pin.get("normative_id") == UID and pin.get("law_id") == LAW and pin.get("revision") == REV and pin.get("source_sha256") == SHA and pin.get("source_path") == PATH and pin.get("source_text") == TEXT and pin.get("kind") == "STRUCTURE"),
        ("implementation is a finite exact caption classifier", 'def sourceText : String := "（施行期日）"' in impl and "def classify" in impl and "near_miss_without_parentheses" in impl and "near_miss_other_heading" in impl),
        ("independent specification does not import implementation", "import JapanTaxLaw" not in spec and "def specIsExactCaption" in spec and 'text == "（施行期日）"' in spec),
        ("spec declares exact law revision and Article 1 scope", LAW in spec and REV in spec and "Article 1" in spec),
        ("tests prove exact and near-miss correspondence", all(x in tests for x in ("exact_caption_classifies", "near_miss_without_parentheses", "near_miss_other_heading", "implementation_spec_correspondence"))),
        ("adversarial H/T/D/C/U and pending legal review recorded", all(f"**{x}**" in review for x in "HTDCU") and "LEGAL_REVIEW_PENDING" in review),
        ("caption is registered in transcription audit with whole-law needle", UID in trans and "FixedAssetEvalSupplementaryCaption exact queue unit" in trans and '"law", None' in trans and TEXT in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
