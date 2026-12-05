#!/usr/bin/env python3
"""Independent pinned-source audit for the art. 1(2) attachment duty."""
from __future__ import annotations

import hashlib
import json
import re
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
LAW_ID = "508M60000400060"
REVISION = "508M60000400060_20261031_508M60000400078"
SNAPSHOT = Path(f"data/raw/{REVISION}.law.json")
EXPECTED_SHA256 = "B6E8CAFA58A7AD7ABEFDAAE2AE12DFB072104C3E69A18956FCF8759E35E9A901"
ARTICLE_TITLE = "第一条"
NEEDLE = (
    "前項の申請書には、申請を行う者の輸入しようとする貨物が、"
    "ニッケル系ステンレス冷延鋼帯及び冷延鋼板であって、その生産に際して"
    "特定国等において熱延鋼帯について冷間圧延をする工程を経て製造されて"
    "いないものである旨を証する書面を添付しなければならない。"
)


def flat(node) -> str:
    if isinstance(node, str):
        return node
    if isinstance(node, dict):
        return "".join(flat(child) for child in node.get("children", []))
    if isinstance(node, list):
        return "".join(flat(child) for child in node)
    return ""


def norm(text: str) -> str:
    return re.sub(r"[\s\u3000]+", "", text or "")


def main() -> int:
    raw = (REPO / SNAPSHOT).read_bytes()
    digest = hashlib.sha256(raw).hexdigest().upper()
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    law_records = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    rec = law_records[0] if len(law_records) == 1 else {}
    current = rec.get("current_revision", {})
    inv_snapshot = rec.get("raw_snapshot", {})
    pin = json.loads((REPO / "data/TRANSCRIPTION_PINS/SteelCertificateAttachment.json").read_text(encoding="utf-8"))
    doc = json.loads(raw)
    articles: list[str] = []

    def walk(node, in_main=False):
        if isinstance(node, dict):
            in_main = in_main or node.get("tag") == "MainProvision"
            if in_main and node.get("tag") == "Article":
                title = "".join(
                    norm(flat(child)) for child in node.get("children", [])
                    if isinstance(child, dict) and child.get("tag") == "ArticleTitle"
                )
                if title == ARTICLE_TITLE:
                    articles.append(flat(node))
                    return
            for child in node.get("children", []):
                walk(child, in_main)
        elif isinstance(node, list):
            for child in node:
                walk(child, in_main)

    walk(doc.get("law_full_text", doc))
    article_text = norm(articles[0]) if len(articles) == 1 else ""
    needle = pin.get("needles", [])
    ok = (
        len(law_records) == 1
        and current.get("law_revision_id") == REVISION
        and current.get("current_revision_status") == "CurrentEnforced"
        and inv_snapshot.get("source_file") == str(SNAPSHOT)
        and inv_snapshot.get("source_sha256", "").upper() == EXPECTED_SHA256
        and digest == EXPECTED_SHA256
        and pin.get("law_id") == LAW_ID
        and pin.get("art") == ARTICLE_TITLE
        and len(needle) == 1
        and norm(needle[0]) == norm(NEEDLE)
        and len(articles) == 1
        and norm(NEEDLE) in article_text
        and article_text.count(norm(NEEDLE)) == 1
    )
    result = {
        "law_id": LAW_ID,
        "revision": REVISION,
        "status": current.get("current_revision_status"),
        "sha256": digest,
        "sha256_pin_ok": digest == EXPECTED_SHA256,
        "article_hits": len(articles),
        "needle_unique_in_article": bool(article_text) and article_text.count(norm(NEEDLE)) == 1,
        "audit_ok": ok,
        "normative_status_promoted": False,
        "legal_review": "LEGAL_REVIEW_PENDING",
    }
    print(json.dumps(result, ensure_ascii=False, indent=2))
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
