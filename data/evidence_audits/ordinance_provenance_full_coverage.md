# FULL-COVERAGE provenance audit — §2 local ordinance layer

Auditor: independent general subagent (session ses_dd3b132cfffeN6Zb4nQOks8hiT).
Read-only, non-sampled audit of all 325 acquisition records and all 1,794
discovery records. Script: `D:\CodexData\Temp\opencode\goal208\audit.py`.
Not legal advice; not a completeness claim.

## Verdict: PASS (0 flags, 0 failures)

- 325/325 `local_id == LOCAL-<lg_code>` and codes within the MIC target set;
  no duplicates; all codes present in discoveries.
- 325/325 `source_file` exists and SHA-256 of stored bytes == `source_sha256`.
- New-schema provenance 316/316: index = Doshisha (index only), `source_url`
  == discovery `official_url`, `discovery_doc_id` == index doc id, zero
  Doshisha-host source URLs. The 9 legacy records lack provenance and are
  reported separately as LEGACY_PROVENANCE (schema-compatible, not failures).
- Phrase facts 316/316 records, 1,896/1,896 booleans recomputed from stored
  text; true counts: 条例 316, 税 316, 税額 316, 第一条 227, 課税 316, 納付 315.
- Status 325/325 `ACQUIRED_MECHANICALLY_REVIEWED`; zero formalization/proof
  claims.
- Discovery statuses partition 1,794: UNFETCHED 1,049, ACQUIRED_SHA_PINNED 316,
  URL_MISSING 294, FETCH_FAILED 82, NO_CANDIDATE 41, NONCANONICAL 10,
  FETCH_UNUSABLE 2. Each acquired code has exactly one acquisition; no failed
  code was acquired; no new-schema acquisition lacks a pinned discovery.

## H/T/D/C/U
- H = a committed ordinance snapshot is the official published text discovered
  via a non-authoritative index and pinned by SHA of the stored normalized text.
- T = full-coverage re-hashing, URL/provenance cross-check, phrase recomputation,
  status and partition checks over both ledgers.
- D = PASS; 0 flags. `raw_sha256` of the original HTTP response is recorded but
  the raw bytes are not stored, so only the stored text is re-hashable.
- C = index authority and legal validity are separate; 9 legacy records use a
  different schema; human legal review remains 0.
- U = none for the mechanical axes within the persisted artifacts.
