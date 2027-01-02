#!/usr/bin/env python3
"""Exact-source audit for the national tax funds supplementary transition rule."""
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
sys.path.insert(0, str(HERE))
import task_queue as tq  # noqa: E402

LAW = "329AC0000000036"
REV = "329AC0000000036_20240101_431AC0000000003"
UID = "NORM|0247806d0427fe7583aa9fb54e9a8f4e79bee3284b6127b9056a0856fbc3a845"
RAW = f"data/raw/{REV}.law.json"
SHA = "6e67e7d7ade6549857ea962bbef7348ac54c891cc17e20b37cb01c4a31d9dd7a"
PATH = "LawBody[18]/SupplProvision/SupplProvision[2]/Article:24/Article#24/Paragraph#1/ParagraphSentence/Sentence#1"
TEXT = "第百十三条の規定による改正前の国税収納金整理資金に関する法律（以下この条において「旧法」という。）第十七条第二号に規定する国税資金支払委託官の施行日前にした行為については、旧法の規定は、なおその効力を有する。"
PIN = "data/TRANSCRIPTION_PINS/NationalTaxFundsLawSupplementaryArt24PreservedActs.json"
MODULE = "NationalTaxFundsLawSupplementaryArt24PreservedActs"


def node_text(node):
    if isinstance(node, str):
        return node
    if isinstance(node, list):
        return "".join(node_text(x) for x in node)
    if isinstance(node, dict):
        return "".join(node_text(x) for x in node.get("children", []))
    return ""


def walk(node):
    if isinstance(node, dict):
        yield node
        for child in node.get("children", []):
            yield from walk(child)
    elif isinstance(node, list):
        for child in node:
            yield from walk(child)


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text())
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW]
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [u for u in tq.build_tasks({"laws": laws}) if u.get("normative_id") == UID]
    pin = json.loads((REPO / PIN).read_text())
    raw_bytes = (REPO / RAW).read_bytes()
    raw = json.loads(raw_bytes)
    articles = [n for n in walk(raw["law_full_text"])
                if n.get("tag") == "Article" and n.get("attr", {}).get("Num") == "24"]
    paragraphs = [n for n in articles[0].get("children", [])
                  if n.get("tag") == "Paragraph" and n.get("attr", {}).get("Num") == "1"] if len(articles) == 1 else []
    exact = "".join(node_text(n) for n in paragraphs[0].get("children", [])
                    if n.get("tag") == "ParagraphSentence") if len(paragraphs) == 1 else ""
    impl = (REPO / f"JapanTaxLaw/{MODULE}.lean").read_text()
    spec = (REPO / f"JapanTaxLaw/{MODULE}Spec.lean").read_text()
    tests = (REPO / f"JapanTaxLaw/{MODULE}Tests.lean").read_text()
    review = (REPO / "docs/adversarial/reviews-national-tax-funds-law-supplementary-art24-preserved-acts.md").read_text()
    trans = (REPO / "scripts/ci/transcription_audit.py").read_text()
    return [
        ("current enforced inventory revision", len(laws) == 1 and current.get("law_revision_id") == REV and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot digest", hashlib.sha256(raw_bytes).hexdigest() == SHA and laws[0]["raw_snapshot"]["source_sha256"].lower() == SHA),
        ("exact supplementary Article 24 paragraph 1 sentence", len(articles) == 1 and len(paragraphs) == 1 and exact == TEXT),
        ("queue exact unit id, path, text, and dependency resolution", len(units) == 1 and units[0].get("source_path") == PATH and units[0].get("text") == TEXT and units[0].get("kind") == "REFERENCE" and not units[0].get("unhandled_conditions")),
        ("pin binds source identity and exact clause", pin.get("normative_id") == UID and pin.get("law_id") == LAW and pin.get("revision") == REV and pin.get("source_sha256") == SHA and pin.get("source_path") == PATH and pin.get("source_text") == TEXT),
        ("implementation encodes both statutory trigger facts", TEXT in impl and "def oldLawContinuesFor" in impl and "isLegacyFundsPaymentEntrustmentOfficer" in impl and "occurredBeforeCommencement" in impl),
        ("independent conditional specification and equivalence tests", "def specOldLawContinues" in spec and "if officer then beforeCommencement else false" in spec and "implementation_spec_correspondence" in tests),
        ("tests exhaust four Boolean cases", all(x in tests for x in ("⟨true, true⟩", "⟨true, false⟩", "⟨false, true⟩", "⟨false, false⟩"))),
        ("H/T/D/C/U and legal-review boundary recorded", all(f"**{x}**" in review for x in "HTDCU") and "LEGAL_REVIEW_PENDING" in review and "not an independent human review" in review),
        ("unit registered in transcription audit", UID in trans and "NationalTaxFundsLawSupplementaryArt24PreservedActs exact queue unit" in trans and TEXT in trans),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
