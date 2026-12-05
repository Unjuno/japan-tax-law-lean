#!/usr/bin/env python3
"""Independent exact-paragraph audit for the combined registration request rule."""
from __future__ import annotations

import hashlib
import json
import re
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
LAW_ID = "322CO0000000109"
REVISION = "322CO0000000109_19470627_000000000000000"
SNAPSHOT = Path(f"data/raw/{REVISION}.law.json")
EXPECTED_SHA256 = "9FF39F03E58B315D04FBB65246DD5A4E64CF8C6A428EAE84C53BB49C530816EC"
ARTICLE_TITLE = "第三条"
NEEDLE = "前二条の場合において同一の登記所の管轄内に在る二箇以上の不動産につき登記を嘱託するには、登記原因又は登記の目的が同一でなくても、同一の嘱託書でその登記を嘱託することができる。"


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
    records = [law for law in inventory["laws"] if law.get("law_id") == LAW_ID]
    rec = records[0] if len(records) == 1 else {}
    current = rec.get("current_revision", {})
    inv_snapshot = rec.get("raw_snapshot", {})
    pin = json.loads((REPO / "data/TRANSCRIPTION_PINS/CombinedRegistrationRequest.json").read_text(encoding="utf-8"))
    doc = json.loads(raw)
    articles: list[dict] = []

    def walk(node, in_main=False):
        if isinstance(node, dict):
            in_main = in_main or node.get("tag") == "MainProvision"
            if in_main and node.get("tag") == "Article":
                title = "".join(norm(flat(child)) for child in node.get("children", [])
                                if isinstance(child, dict) and child.get("tag") == "ArticleTitle")
                if title == ARTICLE_TITLE:
                    articles.append(node)
                    return
            for child in node.get("children", []):
                walk(child, in_main)
        elif isinstance(node, list):
            for child in node:
                walk(child, in_main)

    walk(doc.get("law_full_text", doc))
    paragraphs = []
    if len(articles) == 1:
        def find(node):
            if isinstance(node, dict):
                if node.get("tag") == "Paragraph" and node.get("attr", {}).get("Num") == "1":
                    paragraphs.append(node)
                    return
                for child in node.get("children", []):
                    find(child)
            elif isinstance(node, list):
                for child in node:
                    find(child)
        find(articles[0])
    paragraph_text = norm(flat(paragraphs[0])) if len(paragraphs) == 1 else ""
    pin_needles = pin.get("needles", [])
    ok = (
        len(records) == 1
        and current.get("law_revision_id") == REVISION
        and current.get("current_revision_status") == "CurrentEnforced"
        and inv_snapshot.get("source_file") == str(SNAPSHOT)
        and inv_snapshot.get("source_sha256", "").upper() == EXPECTED_SHA256
        and digest == EXPECTED_SHA256
        and pin.get("law_id") == LAW_ID
        and pin.get("art") == ARTICLE_TITLE
        and len(pin_needles) == 1
        and norm(pin_needles[0]) == norm(NEEDLE)
        and len(articles) == 1
        and len(paragraphs) == 1
        and norm(NEEDLE) in paragraph_text
        and paragraph_text.count(norm(NEEDLE)) == 1
    )
    result = {
        "law_id": LAW_ID,
        "revision": REVISION,
        "status": current.get("current_revision_status"),
        "sha256": digest,
        "sha256_pin_ok": digest == EXPECTED_SHA256,
        "article_hits": len(articles),
        "paragraph_1_hits": len(paragraphs),
        "needle_unique_in_paragraph": bool(paragraph_text) and paragraph_text.count(norm(NEEDLE)) == 1,
        "audit_ok": ok,
        "normative_status_promoted": False,
        "legal_review": "LEGAL_REVIEW_PENDING",
    }
    print(json.dumps(result, ensure_ascii=False, indent=2))
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
