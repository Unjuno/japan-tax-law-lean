# Local ordinance URL discovery (machine-generated)

Do not hand-edit. Regenerate: `python scripts/law_audit/inventory/discover_local_ordinances.py` then `python scripts/law_audit/inventory/local_ordinance_discovery_ledger.py`.

The Doshisha 条例Webアーカイブデータベース is a **non-authoritative discovery index only**. It supplies each ordinance's `original_url` pointing to the municipality's own published text. No Doshisha-retained content is used as statutory text, and a discovered URL is **not** an acquisition, formalization or proof. SHA pinning happens only in `acquire_discovered_ordinances.py`.

- targets: 1794
- index documents fetched: 10838
- query: `title:税 AND type:条例, fq=collection:c2607 (latest 2026-07 snapshot)`

| status | count |
|---|---:|
| ACQUIRED_OFFICIAL_SHA_PINNED | 316 |
| DISCOVERED_NONCANONICAL_CANDIDATE | 10 |
| DISCOVERED_OFFICIAL_URL_MISSING | 294 |
| DISCOVERED_OFFICIAL_URL_UNFETCHED | 1049 |
| NO_TAX_ORDINANCE_CANDIDATE | 41 |
| OFFICIAL_FETCH_FAILED | 82 |
| OFFICIAL_FETCH_UNUSABLE | 2 |

Acquisition, formalization and human legal review remain separate axes.
