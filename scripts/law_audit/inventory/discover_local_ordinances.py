#!/usr/bin/env python3
"""Discover OFFICIAL local tax ordinance URLs (Objective §2, discovery axis only).

The Doshisha University 条例Webアーカイブデータベース is used ONLY as a
non-authoritative discovery index: its Solr endpoint supplies each ordinance's
《original_url》, which points to the municipality's own published text. No
Doshisha-retained content is treated as statutory text and no norm is marked
acquired by this script. Run acquire_discovered_ordinances.py afterwards to
fetch and SHA-pin the official bytes.

Usage: python scripts/law_audit/inventory/discover_local_ordinances.py
"""
from __future__ import annotations

import collections
import json
import urllib.parse
import urllib.request
from pathlib import Path

REPO = Path(__file__).resolve().parents[3]
SOURCE = REPO / "data" / "local_governments.json"
OUT = REPO / "data" / "local_ordinance_discoveries.json"
API = "https://jorei.slis.doshisha.ac.jp/api/reiki/select"
FL = ("municipality_id,prefecture,city,title,type,id,reiki_id,"
      "original_url,reiki_url,updated_date,collection,last_updated_date")


def fetch(start: int, rows: int = 2000) -> dict:
    params = {"q": "title:税 AND type:条例", "fq": "collection:c2607",
              "fl": FL, "rows": str(rows), "start": str(start),
              "sort": "id asc", "all": "true"}
    url = API + "?" + urllib.parse.urlencode(params)
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(req, timeout=120) as r:
        return json.loads(r.read().decode("utf-8", errors="replace"))


def rank(doc: dict, target: dict):
    title = str(doc.get("title", ""))
    score = 0
    if title.endswith("税条例"):
        score += 10
    if any(title.endswith(s) for s in ("市税条例", "県税条例", "府税条例", "道税条例")):
        score += 8
    if target.get("city_name") and title.startswith(target["city_name"]):
        score += 6
    if target.get("pref_name") and title.startswith(target["pref_name"]):
        score += 3
    if doc.get("original_url"):
        score += 4
    if any(x in title for x in ("宿泊税", "固定資産税", "たばこ税", "軽油引取税",
                                "所得税", "法人税", "消費税", "施行")):
        score -= 12
    return -score, title


def build() -> dict:
    # Preserve acquisition/fetch outcomes already recorded for a code so that a
    # re-run of discovery never resurrects an acquired unit as "unfetched".
    previous = {}
    if OUT.exists():
        prev = json.loads(OUT.read_text(encoding="utf-8"))
        previous = {r["code"]: r for r in prev.get("records", [])}
    source = json.loads(SOURCE.read_text(encoding="utf-8"))
    targets = []
    for layer in ("municipalities", "prefectures"):
        for r in source["layers"][layer]:
            targets.append({"code": r["code"], "name": r["name"], "layer": layer,
                            "city_name": r.get("city_name", r.get("name", "")),
                            "pref_name": r.get("pref_name", "")})
    docs: list[dict] = []
    start, total = 0, None
    while True:
        resp = fetch(start)["response"]
        total = resp["numFound"]
        page = resp.get("docs", [])
        docs.extend(page)
        start += len(page)
        if not page or start >= total or start >= 20000:
            break
    by = collections.defaultdict(list)
    for doc in docs:
        by[str(doc.get("municipality_id", ""))].append(doc)
    records, stats = [], collections.Counter()
    for t in targets:
        candidates = by.get(t["code"], [])
        if not candidates:
            stats["no_candidate"] += 1
            records.append({"code": t["code"], "name": t["name"], "layer": t["layer"],
                            "status": "NO_TAX_ORDINANCE_CANDIDATE"})
            continue
        best = sorted(candidates, key=lambda d: rank(d, t))[0]
        title, url = str(best.get("title", "")), best.get("original_url")
        if not url:
            status, stats["no_official_url"] = "DISCOVERED_OFFICIAL_URL_MISSING", stats["no_official_url"] + 1
        elif not title.endswith("税条例"):
            status = "DISCOVERED_NONCANONICAL_CANDIDATE"
            stats["noncanonical_title"] += 1
        else:
            status = "DISCOVERED_OFFICIAL_URL_UNFETCHED"
            stats["discovered"] += 1
        prior = previous.get(t["code"], {})
        if prior.get("status") in ("ACQUIRED_OFFICIAL_SHA_PINNED", "OFFICIAL_FETCH_FAILED",
                                   "OFFICIAL_FETCH_UNUSABLE"):
            status = prior["status"]
        records.append({"code": t["code"], "name": t["name"], "layer": t["layer"],
                        "status": status,
                        "fetch_failure": prior.get("fetch_failure", ""),
                        "index": "DOSHISHA_JOREI_NON_AUTHORITATIVE",
                        "index_doc_id": best.get("id"), "reiki_id": best.get("reiki_id"),
                        "title": title, "official_url": url,
                        "index_reiki_url": best.get("reiki_url"),
                        "index_updated_date": best.get("last_updated_date") or best.get("updated_date"),
                        "candidate_count": len(candidates)})
    return {
        "source_index": "https://jorei.slis.doshisha.ac.jp/ (non-authoritative discovery only)",
        "api": API,
        "query": "title:税 AND type:条例, fq=collection:c2607 (latest 2026-07 snapshot)",
        "note": "Discovery only. No Doshisha content is statutory text. SHA pin requires "
                "successful official-URL fetch; see acquire_discovered_ordinances.py.",
        "targets": len(targets), "index_docs": len(docs),
        "stats": dict(stats), "records": records,
    }


if __name__ == "__main__":
    payload = build()
    OUT.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")
    print("discoveries", payload["targets"], payload["stats"])
