#!/usr/bin/env python3
"""Acquire OFFICIAL local tax ordinance text from discovered URLs (Objective §2).

Discovery source: Doshisha 条例Webアーカイブデータベース, used ONLY as a
non-authoritative index of 《original_url》. No Doshisha-retained content is
used as statutory text: this script downloads the municipality's own published
URL, strips HTML, SHA-pins both the raw response bytes and the stored
normalized text, and records mechanical phrase facts. Human legal review is a
separate axis and remains pending.

Usage: python scripts/law_audit/inventory/acquire_discovered_ordinances.py --limit 200
"""
from __future__ import annotations

import argparse
import concurrent.futures
import hashlib
import html
import json
import re
import ssl
import urllib.error
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

REPO = Path(__file__).resolve().parents[3]
DISCOVERIES = REPO / "data" / "local_ordinance_discoveries.json"
ACQUISITIONS = REPO / "data" / "local_ordinance_acquisitions.json"
RAW_DIR = REPO / "data" / "raw" / "local_ordinances"
UA = {"User-Agent": "Mozilla/5.0 (japan-tax-law-lean; §2 ordinance acquisition)"}


def normalize(raw: bytes) -> str:
    s = raw.decode("utf-8", errors="replace")
    s = re.sub(r"(?is)<(script|style)[^>]*>.*?</\1>", " ", s)
    s = re.sub(r"(?s)<[^>]+>", " ", s)
    s = html.unescape(s)
    return re.sub(r"[\s\u3000]+", "", s)


def fetch(url: str):
    """Return (bytes, tls_verified) — verified TLS first, explicit fallback."""
    last = None
    for ctx, verified in ((None, True), (ssl._create_unverified_context(), False)):
        try:
            req = urllib.request.Request(url, headers=UA)
            with urllib.request.urlopen(req, timeout=30, context=ctx) as r:
                return r.read(), verified
        except Exception as e:  # noqa: BLE001 - recorded as FETCH_FAILED
            last = e
    raise last


def acquire(rec: dict) -> dict:
    code = rec["code"]
    try:
        raw, tls_verified = fetch(rec["official_url"])
    except Exception as e:  # noqa: BLE001
        return {"code": code, "status": "OFFICIAL_FETCH_FAILED",
                "reason": f"{type(e).__name__}: {str(e)[:120]}"}
    text = normalize(raw)
    facts = {
        "has_ordinance_token": "条例" in text,
        "has_tax_token": "税" in text,
        "has_tax_amount": "税額" in text,
        "has_article_1": "第一条" in text or "第1条" in text,
        "has_levy": "課税" in text,
        "has_payment": "納付" in text or "納入" in text,
    }
    if not (facts["has_ordinance_token"] and facts["has_tax_token"] and len(text) > 2000):
        return {"code": code, "status": "OFFICIAL_FETCH_UNUSABLE", "facts": facts,
                "raw_sha256": hashlib.sha256(raw).hexdigest()}
    name = re.sub(r"[^A-Za-z0-9]+", "_", rec["name"])[:40].strip("_")
    path = RAW_DIR / f"{code}_{name}_tax_ordinance.txt"
    path.write_text(text, encoding="utf-8")
    text_sha = hashlib.sha256(path.read_bytes()).hexdigest()
    return {
        "code": code, "status": "ACQUIRED_MECHANICALLY_REVIEWED",
        "source_file": str(path.relative_to(REPO)).replace("/", "\\"),
        "source_sha256": text_sha,
        "raw_sha256": hashlib.sha256(raw).hexdigest(),
        "raw_bytes": len(raw), "text_len_normalized": len(text),
        "tls_verified": tls_verified, "facts": facts,
    }


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--limit", type=int, default=200)
    ap.add_argument("--workers", type=int, default=12)
    args = ap.parse_args()
    disc = json.loads(DISCOVERIES.read_text(encoding="utf-8"))
    acq = json.loads(ACQUISITIONS.read_text(encoding="utf-8"))
    existing = {r["local_id"] for r in acq.get("records", [])}
    pending = [r for r in disc["records"]
               if r.get("status") == "DISCOVERED_OFFICIAL_URL_UNFETCHED"
               and r.get("official_url") and f"LOCAL-{r['code']}" not in existing]
    pending = pending[:args.limit]
    print("pending", len(pending))
    RAW_DIR.mkdir(parents=True, exist_ok=True)
    results = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
        for res in ex.map(acquire, pending):
            results.append(res)
            print(res["code"], res["status"])
    by_code = {r["code"]: r for r in results}
    now = datetime.now(timezone.utc).isoformat()
    added = 0
    for rec in pending:
        res = by_code[rec["code"]]
        if res["status"] == "ACQUIRED_MECHANICALLY_REVIEWED":
            acq["records"].append({
                "acquired_at": now,
                "local_id": f"LOCAL-{rec['code']}",
                "lg_code": rec["code"],
                "name": rec["title"],
                "pref_name": rec.get("name", ""),
                "source_url": rec["official_url"],
                "source_file": res["source_file"],
                "source_sha256": res["source_sha256"],
                "raw_sha256": res["raw_sha256"],
                "raw_bytes": res["raw_bytes"],
                "text_len_normalized": res["text_len_normalized"],
                "tls_verified": res["tls_verified"],
                "discovery_source": "DOSHISHA_JOREI_NON_AUTHORITATIVE (index only)",
                "discovery_doc_id": rec.get("index_doc_id"),
                "status": "ACQUIRED_MECHANICALLY_REVIEWED",
                "mechanical_review": {
                    "facts": res["facts"],
                    "sha_verified": True,
                    "tool": "scripts/law_audit/inventory/acquire_discovered_ordinances.py",
                    "note": "SHA pin + normalized-text phrase extraction only; NOT human legal review",
                },
                "note": "Official municipality-published URL fetched; SHA pinned; "
                        "human legal review pending",
            })
            rec["status"] = "ACQUIRED_OFFICIAL_SHA_PINNED"
            added += 1
        else:
            rec["status"] = res["status"]
            rec["fetch_failure"] = res.get("reason", "")
    ACQUISITIONS.write_text(json.dumps(acq, ensure_ascii=False, indent=2), encoding="utf-8")
    DISCOVERIES.write_text(json.dumps(disc, ensure_ascii=False, indent=2), encoding="utf-8")
    counts = {}
    for res in results:
        counts[res["status"]] = counts.get(res["status"], 0) + 1
    print("added", added, "counts", counts)


if __name__ == "__main__":
    main()
