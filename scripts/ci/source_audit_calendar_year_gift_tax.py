#!/usr/bin/env python3
"""Verify the pinned statutory text that composes the gift-tax regression.

This source correspondence check is separate from Lean proofs and does not
promote any normative-unit status or make a legal-review determination.
"""
from __future__ import annotations

import hashlib
import json
import re
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
PINS = {
    "325AC0000000073": {
        "revision": "325AC0000000073_20260401_506AC0000000008",
        "path": "data/raw/325AC0000000073_20260401_506AC0000000008.law.json",
        "sha256": "C01BB9BE910CE849C82E26F1DD5D262DDF5BB55A1BF042512451460F275043A7",
        "articles": {
            "21_5": ["課税価格から六十万円を控除する"],
            "21_7": ["前二条の規定による控除後の課税価格", "百分の十"],
        },
    },
    "332AC0000000026": {
        "revision": "332AC0000000026_20261101_507AC0000000013",
        "path": "data/raw/332AC0000000026_20261101_507AC0000000013.law.json",
        "sha256": "E6E6013BBC0608C6B48DEA01D50AC847C3E5D094F0420223171FFE1B5CF8D5EE",
        "articles": {
            "70_2_4": [
                "相続税法第二十一条の五の規定にかかわらず、課税価格から百十万円を控除する",
                "前項の規定により控除された額は、相続税法その他贈与税に関する法令の規定の適用については、相続税法第二十一条の五の規定により控除されたものとみなす",
            ],
            "70_2_5": [
                "相続税法第二十一条の七の規定にかかわらず",
                "前条の規定による控除後の課税価格",
            ],
        },
    },
}


def flat(node) -> str:
    if isinstance(node, str):
        return node
    if isinstance(node, dict):
        return "".join(flat(child) for child in node.get("children", []))
    if isinstance(node, list):
        return "".join(flat(child) for child in node)
    return ""


def norm(text: str) -> str:
    return re.sub(r"[\s\u3000]+", "", text)


def main() -> int:
    inventory = json.loads((REPO / "data/INVENTORY.json").read_text(encoding="utf-8"))
    laws = {law["law_id"]: law for law in inventory["laws"]}
    results = []
    for law_id, pin in PINS.items():
        path = REPO / pin["path"]
        raw = path.read_bytes()
        digest = hashlib.sha256(raw).hexdigest().upper()
        doc = json.loads(raw)
        law = laws.get(law_id, {})
        rev = law.get("current_revision", {})
        snapshot = law.get("raw_snapshot", {})
        metadata_ok = (
            rev.get("law_revision_id") == pin["revision"]
            and rev.get("current_revision_status") == "CurrentEnforced"
            and snapshot.get("source_file") == pin["path"]
            and snapshot.get("source_sha256", "").upper() == pin["sha256"]
        )
        sha_ok = digest == pin["sha256"]
        article_nodes: dict[str, list[str]] = {num: [] for num in pin["articles"]}

        def walk(node) -> None:
            if isinstance(node, dict):
                if node.get("tag") == "Article":
                    num = (node.get("attr") or {}).get("Num")
                    if num in article_nodes:
                        article_nodes[num].append(norm(flat(node)))
                for child in node.get("children", []):
                    walk(child)
            elif isinstance(node, list):
                for child in node:
                    walk(child)

        walk(doc.get("law_full_text", {}))
        article_results = []
        for article, needles in pin["articles"].items():
            texts = article_nodes[article]
            matches = [needle for needle in needles if len(texts) == 1 and norm(needle) in texts[0]]
            article_results.append({
                "article": article,
                "article_node_count": len(texts),
                "needles": needles,
                "needles_found": matches,
                "ok": len(texts) == 1 and len(matches) == len(needles),
            })
        ok = metadata_ok and sha_ok and all(item["ok"] for item in article_results)
        results.append({
            "law_id": law_id,
            "revision": pin["revision"],
            "path": pin["path"],
            "sha256": digest,
            "sha256_pin_ok": sha_ok,
            "inventory_current_enforced_pin_ok": metadata_ok,
            "articles": article_results,
            "ok": ok,
        })

    passed = all(result["ok"] for result in results)
    print(json.dumps({
        "audit": "calendar-year-gift-tax-source-correspondence",
        "result": "PASS" if passed else "FAIL",
        "sources": results,
        "normative_status_promoted": False,
        "legal_review": "LEGAL_REVIEW_PENDING",
    }, ensure_ascii=False, indent=2))
    return 0 if passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
