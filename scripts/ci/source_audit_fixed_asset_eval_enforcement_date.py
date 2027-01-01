#!/usr/bin/env python3
"""Exact-source and bounded-model audit for the fixed asset allocation rule's commencement date."""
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
UID = "NORM|326eed3a35ff272430758de7582b4c110b786b747f128ecd3a425dfaef5a67d9"
RAW = "data/raw/328M50000002091_20240425_506M60000008045.law.json"
SHA = "01477ef593202dc3de1eca0b9470bfb914fc9091da6e95bb0b41a3da9fe3cde5"
PIN = "data/TRANSCRIPTION_PINS/FixedAssetEvalEnforcementDate.json"
MODULE = "FixedAssetEvalEnforcementDateExact"
TEXT = "この省令は、昭和五十七年四月一日から施行する。"
SOURCE_PATH = "LawBody[18]/SupplProvision/SupplProvision[1]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1"


def audit():
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text())
    laws = [law for law in inventory["laws"] if law.get("law_id") == LAW]
    current = laws[0].get("current_revision", {}) if len(laws) == 1 else {}
    units = [unit for unit in tq.build_tasks({"laws": laws})
             if unit.get("normative_id") == UID]
    pin = json.loads((REPO / PIN).read_text())
    raw_bytes = (REPO / RAW).read_bytes()
    raw = json.loads(raw_bytes)
    implementation = (REPO / f"JapanTaxLaw/{MODULE}.lean").read_text()
    spec = (REPO / f"JapanTaxLaw/{MODULE}Spec.lean").read_text()
    tests = (REPO / f"JapanTaxLaw/{MODULE}Tests.lean").read_text()
    review = (REPO / "docs/adversarial/reviews-fixed-asset-eval-enforcement-date.md").read_text()
    independent_review = (REPO / "docs/INDEPENDENT_SOURCE_REVIEW.md").read_text()
    unit_doc = (REPO / "docs/UNIT_FIXED_ASSET_EVAL_ENFORCEMENT_DATE.md").read_text()
    transcription = (REPO / "scripts/ci/transcription_audit.py").read_text()

    # Resolve the exact nested e-Gov XML leaf for 1982's supplementary provision.
    law_node = raw["law_full_text"]
    body = [node for node in law_node["children"]
            if isinstance(node, dict) and node.get("tag") == "LawBody"]
    supplements = [node for node in body[0]["children"]
                   if isinstance(node, dict) and node.get("tag") == "SupplProvision"]
    target = next(node for node in supplements
                  if node.get("attr", {}).get("AmendLawNum")
                  == "昭和五七年三月三一日自治省令第九号")
    article = next(node for node in target["children"]
                   if isinstance(node, dict) and node.get("tag") == "Article"
                   and node.get("attr", {}).get("Num") == "1")
    paragraph = next(node for node in article["children"]
                     if isinstance(node, dict) and node.get("tag") == "Paragraph"
                     and node.get("attr", {}).get("Num") == "1")
    sentence = next(node for node in paragraph["children"]
                    if isinstance(node, dict) and node.get("tag") == "ParagraphSentence")
    sentence_nodes = [node for node in sentence["children"]
                      if isinstance(node, dict) and node.get("tag") == "Sentence"]
    exact_source = "".join(str(part) for part in sentence_nodes[0]["children"])

    return [
        ("inventory binds the current enforced revision",
         len(laws) == 1 and current.get("law_revision_id") == REV
         and current.get("current_revision_status") == "CurrentEnforced"),
        ("raw snapshot SHA-256 matches the current inventory",
         hashlib.sha256(raw_bytes).hexdigest() == SHA
         and laws[0]["raw_snapshot"]["source_sha256"].lower() == SHA),
        ("e-Gov XML resolves the exact supplementary sentence",
         len(body) == 1 and body[0]["children"].index(target) == 18
         and target.get("attr", {}).get("AmendLawNum") == "昭和五七年三月三一日自治省令第九号"
         and exact_source == TEXT),
        ("queue unit matches exact coordinates, text, and effect classification",
         len(units) == 1 and units[0].get("source_path") == SOURCE_PATH
         and units[0].get("text") == TEXT and units[0].get("kind") == "EFFECT"
         and not units[0].get("unhandled_conditions")),
        ("pin binds normative id, revision, exact coordinates, and source digest",
         pin.get("normative_id") == UID and pin.get("law_id") == LAW
         and pin.get("revision") == REV and pin.get("source_sha256") == SHA
         and pin.get("source_path") == SOURCE_PATH and pin.get("source_text") == TEXT),
        ("implementation converts Showa 57 to 1982 and models the stated start date",
         "def showaToSeireki" in implementation and "1925 + showaYear" in implementation
         and "enforcementDate" in implementation and "(1982, 4, 1)" in implementation),
        ("spec is independent and uses tuple-component ordering",
         "import JapanTaxLaw.FixedAssetEvalEnforcementDateExact" not in spec
         and "namespace JapanTaxLaw.FixedAssetEvalEnforcementDateExactSpec" in spec
         and "def specInForce" in spec and "d.1 > 1982" in spec),
        ("tests cover before, exact boundary, after, future, and spec correspondence",
         all(token in tests for token in ("(1981, 12, 31)", "(1982, 3, 31)",
             "(1982, 4, 1)", "(1982, 4, 2)", "(2030, 1, 1)", "specInForce"))),
        ("module-specific H/T/D/C/U review records pending human legal review",
         all(f"**{axis}**" in review for axis in "HTDCU")
         and "LEGAL_REVIEW_PENDING" in review),
        ("independent raw-source re-extraction is recorded for this exact module",
         "### FixedAssetEvalEnforcementDateExact.lean" in independent_review
         and "独立" in independent_review and UID in independent_review),
        ("unit documentation separates the operative sentence from its caption",
         UID in unit_doc and "ArticleCaption" in unit_doc and "NOT MODELLED" in unit_doc),
        ("exact source sentence is registered in the transcription audit",
         UID in transcription and "FixedAssetEvalEnforcementDateExact exact queue unit" in transcription
         and TEXT in transcription),
    ]


if __name__ == "__main__":
    checks = audit()
    for label, ok in checks:
        print(("PASS " if ok else "FAIL ") + label)
    raise SystemExit(0 if all(ok for _, ok in checks) else 1)
