#!/usr/bin/env python3
"""Pinned audit for treaty entity member applications, Order art. 2(4)."""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "scripts/ci"))
import task_queue as tq  # noqa: E402

LAW_ID = "416M60000040025"
REVISION = "416M60000040025_20250401_507M60000040034"
RAW_REL = f"data/raw/{REVISION}.law.json"
RAW_SHA256 = "ce66d8c6a16c9f26444f98cb3b69bc1057ceadbe353554dbaed311a8970077ae"
UNIT1 = "NORM|0c5bbb344cb4d605c413e96fc5521b0532958d99ae7cc3a70be1e4c45844fb23"
UNIT2 = "NORM|387cfafd45ebb614f7a3ff5476524df5b787bf0fb8b42c6c076754db589b7063"
PATH1 = "LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#4/ParagraphSentence/Sentence#1"
PATH2 = "LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#4/ParagraphSentence/Sentence#2"
SENTENCE1 = "相手国団体所得、第三国団体所得又は特定所得（以下この項において「相手国団体所得等」という。）の支払を受ける第二項第三号ハに規定する相手国団体、同項第四号ハに規定する第三国団体又は同項第五号ハに規定する相手国団体（以下この項において「相手国団体等」という。）の構成員（以下この項において「相手国団体等構成員」という。）がその支払を受ける当該相手国団体所得等に係る相手国団体等の他の全ての構成員から、当該他の全ての構成員が支払を受ける当該相手国団体等に係る相手国団体所得等につき当該他の全ての構成員が提出する第一項に規定する申請書（以下この項において「構成員認定申請書」という。）に記載すべき第二項第三号から第五号までに規定する事項の通知を受けた場合には、当該相手国団体等構成員は、その支払を受ける当該相手国団体所得等につき当該相手国団体等構成員に係る同項第三号から第五号までに掲げる事項のほか、当該通知を受けた事項を併せて記載した構成員認定申請書を第一項の規定に基づき提出することができる。"
SENTENCE2 = "この場合において、当該他の全ての構成員については、その者が支払を受ける当該相手国団体等に係る相手国団体所得等につき構成員認定申請書の提出があったものとみなす。"


def flat(node: object) -> str:
    if isinstance(node, str):
        return node
    if isinstance(node, list):
        return "".join(flat(x) for x in node)
    if isinstance(node, dict):
        return "".join(flat(x) for x in node.get("children", []))
    return ""


def walk(node: object):
    if isinstance(node, dict):
        yield node
        for child in node.get("children", []):
            yield from walk(child)
    elif isinstance(node, list):
        for child in node:
            yield from walk(child)


def audit() -> list[tuple[str, bool]]:
    inv = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = [x for x in inv.get("laws", []) if x.get("law_id") == LAW_ID]
    law = laws[0] if len(laws) == 1 else {}
    tasks = tq.build_tasks({"laws": [law]}) if law else []
    by_id = {t.get("normative_id"): t for t in tasks}
    raw_path = REPO / RAW_REL
    raw_bytes = raw_path.read_bytes() if raw_path.is_file() else b""
    raw = json.loads(raw_bytes) if raw_bytes else {}
    articles = [x for x in walk(raw.get("law_full_text"))
                if x.get("tag") == "Article" and str((x.get("attr") or {}).get("Num", "")) == "2"]
    paragraphs = [x for x in articles[0].get("children", [])
                  if x.get("tag") == "Paragraph" and str((x.get("attr") or {}).get("Num", "")) == "4"] if len(articles) == 1 else []
    sentences = [x for x in walk(paragraphs[0]) if x.get("tag") == "Sentence"] if len(paragraphs) == 1 else []
    by_num = {str((x.get("attr") or {}).get("Num", "")): flat(x) for x in sentences}
    impl = (REPO / "JapanTaxLaw/TreatyEntityMemberApplication.lean").read_text(encoding="utf-8")
    spec = (REPO / "JapanTaxLaw/TreatyEntityMemberApplicationSpec.lean").read_text(encoding="utf-8")
    tests = (REPO / "JapanTaxLaw/TreatyEntityMemberApplicationTests.lean").read_text(encoding="utf-8")
    review_path = REPO / "docs/adversarial/reviews-treaty-entity-member-application.md"
    review = review_path.read_text(encoding="utf-8") if review_path.is_file() else ""
    return [
        ("inventory points to the pinned current ministerial ordinance revision",
         bool(law and law.get("current_revision", {}).get("law_revision_id") == REVISION)),
        ("raw source digest matches the committed pin",
         bool(raw_bytes) and hashlib.sha256(raw_bytes).hexdigest() == RAW_SHA256),
        ("both normative units match their exact sentence paths and source text",
         by_id.get(UNIT1, {}).get("source_path") == PATH1
         and by_id.get(UNIT1, {}).get("text") == SENTENCE1
         and by_id.get(UNIT2, {}).get("source_path") == PATH2
         and by_id.get(UNIT2, {}).get("text") == SENTENCE2),
        ("raw Article 2(4) sentence 1 and sentence 2 are verbatim",
         by_num.get("1") == SENTENCE1 and by_num.get("2") == SENTENCE2),
        ("implementation pins both source sentences and separates permission from deemed filing",
         SENTENCE1 in impl and SENTENCE2 in impl
         and all(s in impl for s in ("maySubmitCombinedApplication", "otherMembersDeemedFiled", "combinedApplicationSubmitted"))),
        ("independent spec and tests distinguish missing conditions from no actual filing",
         all(s in spec for s in ("specMaySubmitCombinedApplication", "specOtherMembersDeemedFiled", "agreeOtherMembersDeemedFiled"))
         and all(s in tests for s in ("⟨true, false, true⟩", "allNoticeFacts false", "allNoticeFacts true"))),
        ("review leaves treaty classification, external conditions, and human review pending",
         all(s in review for s in ("LEGAL_REVIEW_PENDING", "caller-established", "NOT FULLY_VERIFIED", "所得分類"))),
    ]


def main() -> int:
    checks = audit()
    for label, ok in checks:
        print(f"{'PASS' if ok else 'FAIL'} {label}")
    return 0 if all(ok for _, ok in checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
