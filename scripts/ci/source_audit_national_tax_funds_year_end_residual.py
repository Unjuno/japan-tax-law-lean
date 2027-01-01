#!/usr/bin/env python3
"""Exact source audit for the tax-funds year-end residual rule."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW = "329M50000040039"
REV = "329M50000040039_20260924_508M60000040059"
UID = "NORM|209041f44c26ba298c4465c5469e187c8b9ea97e74db72fa147f6f8c76eb4a82"
RAW = f"data/raw/{REV}.law.json"
SHA = "b781497137bc1b026f06a18fc973d3cc6e48e315dc432d99dd84f1f1b08058df"
PIN = "data/TRANSCRIPTION_PINS/NationalTaxFundsYearEndResidual.json"
PATH = "LawBody[3]/MainProvision/MainProvision[5]/Article:139/Article#139/Paragraph#2/ParagraphSentence/Sentence#1"
TEXT = "前項に規定する国税資金勘定及び還付資金勘定の毎年度における受入金額の総額から支払金額の総額を控除した残余の額は、これを払い出し、翌年度の各勘定の受入れとして整理するものとする。"
MODULE = "NationalTaxFundsYearEndResidual"


def node_text(node):
    if isinstance(node, str):
        return node
    if isinstance(node, list):
        return "".join(node_text(x) for x in node)
    if isinstance(node, dict):
        return "".join(node_text(x) for x in node.get("children", []))
    return ""


def find_article_139(root):
    found = []
    def walk(node):
        if isinstance(node, dict):
            if node.get("tag") == "Article" and node.get("attr", {}).get("Num") == "139":
                found.append(node)
            for child in node.get("children", []):
                walk(child)
        elif isinstance(node, list):
            for child in node:
                walk(child)
    walk(root)
    return found


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text())
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW]
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    pin = json.loads((REPO / PIN).read_text())
    raw_bytes = (REPO / RAW).read_bytes()
    raw = json.loads(raw_bytes)
    article = find_article_139(raw["law_full_text"])
    paragraphs = [n for n in article[0].get("children", []) if n.get("tag") == "Paragraph" and n.get("attr", {}).get("Num") == "2"] if len(article) == 1 else []
    sentence_texts = [node_text(n) for n in paragraphs[0].get("children", []) if n.get("tag") == "ParagraphSentence"] if len(paragraphs) == 1 else []
    exact_sentence = "".join(sentence_texts)
    impl = (REPO / f"JapanTaxLaw/{MODULE}.lean").read_text()
    spec = (REPO / f"JapanTaxLaw/{MODULE}Spec.lean").read_text()
    tests = (REPO / f"JapanTaxLaw/{MODULE}Tests.lean").read_text()
    review = (REPO / "docs/adversarial/reviews-national-tax-funds-year-end-residual.md").read_text()
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text()

    return [
        ("current enforced inventory revision", len(laws) == 1 and current.get("law_revision_id") == REV and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot digest", hashlib.sha256(raw_bytes).hexdigest() == SHA and laws[0]["raw_snapshot"]["source_sha256"].lower() == SHA),
        ("exact Article 139 paragraph 2 sentence", len(article) == 1 and len(paragraphs) == 1 and exact_sentence == TEXT),
        ("queue unit exact id, kind, path, text, and no unresolved dependencies", len(units) == 1 and units[0].get("source_path") == PATH and units[0].get("text") == TEXT and units[0].get("kind") == "REFERENCE" and not units[0].get("dependencies") and not units[0].get("unhandled_conditions")),
        ("pin binds law, revision, id, path, digest, and sentence", pin.get("normative_id") == UID and pin.get("law_id") == LAW and pin.get("revision") == REV and pin.get("source_sha256") == SHA and pin.get("source_path") == PATH and pin.get("source_text") == TEXT and pin.get("kind") == "REFERENCE"),
        ("implementation pins the sentence and uses signed residual without a hidden floor", TEXT in impl and "def residualAmount" in impl and "Int.ofNat totals.receipts - Int.ofNat totals.payments" in impl and "def disposition" in impl),
        ("independent specification restates exact source, residual and next-year booking", "import JapanTaxLaw.NationalTaxFundsYearEndResidual" not in spec and "def specSourceText" in spec and TEXT in spec and "def specResidual" in spec and "def specDisposition" in spec),
        ("tests cover surplus, deficit, equality, next year, and correspondence", all(x in tests for x in ("residualAmount", "-7", "implementation_spec_correspondence", "receipt_payment_balance"))),
        ("H/T/D/C/U review and legal-review boundary recorded", all(f"**{x}**" in review for x in "HTDCU") and "LEGAL_REVIEW_PENDING" in review and "not an independent human review" in review),
        ("unit is registered in transcription audit", UID in trans and "NationalTaxFundsYearEndResidual exact queue unit" in trans and TEXT in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
