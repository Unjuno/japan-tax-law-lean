#!/usr/bin/env python3
"""Machine-generated §2 discovery coverage report (separate from acquisition)."""
from __future__ import annotations

import collections
import hashlib
import json
from pathlib import Path

REPO = Path(__file__).resolve().parents[3]
SRC = REPO / "data" / "local_ordinance_discoveries.json"
OUT = REPO / "docs" / "LOCAL_ORDINANCE_DISCOVERY.md"


def build() -> str:
    d = json.loads(SRC.read_text(encoding="utf-8"))
    statuses = collections.Counter(r.get("status", "") for r in d["records"])
    by_pref = collections.Counter()
    for r in d["records"]:
        if r.get("status") == "DISCOVERED_OFFICIAL_URL_UNFETCHED":
            by_pref[r.get("name", "")[:2]] += 1
    lines = [
        "# Local ordinance URL discovery (machine-generated)",
        "",
        "Do not hand-edit. Regenerate: "
        "`python scripts/law_audit/inventory/discover_local_ordinances.py` then "
        "`python scripts/law_audit/inventory/local_ordinance_discovery_ledger.py`.",
        "",
        "The Doshisha 条例Webアーカイブデータベース is a **non-authoritative discovery "
        "index only**. It supplies each ordinance's `original_url` pointing to the "
        "municipality's own published text. No Doshisha-retained content is used as "
        "statutory text, and a discovered URL is **not** an acquisition, formalization "
        "or proof. SHA pinning happens only in `acquire_discovered_ordinances.py`.",
        "",
        f"- targets: {d['targets']}",
        f"- index documents fetched: {d['index_docs']}",
        f"- query: `{d['query']}`",
        "",
        "| status | count |",
        "|---|---:|",
    ]
    for k, v in sorted(statuses.items()):
        lines.append(f"| {k} | {v} |")
    lines += ["", "Acquisition, formalization and human legal review remain separate axes."]
    return "\n".join(lines) + "\n"


if __name__ == "__main__":
    OUT.write_text(build(), encoding="utf-8")
    print("wrote", OUT)
