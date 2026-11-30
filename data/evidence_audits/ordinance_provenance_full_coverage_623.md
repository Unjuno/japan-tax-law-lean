# FULL-COVERAGE provenance re-audit — §2 local ordinance layer (623 + 1,794)

Auditor: independent general subagent (session ses_dd3a425dcffeI64F3fk1Ek090U).
Read-only, non-sampled re-audit after the third acquisition batch: all 623
acquisition records (614 new-schema + 9 legacy) and all 1,794 discovery records.
Script: `D:\CodexData\Temp\opencode\goal208\audit_full.py`.
Not legal advice; not a completeness claim.

## Verdict: PASS (0 flags)

- Identity/codes: 0 bad `LOCAL-<lg_code>`, 0 codes outside MIC targets, 0
  duplicate acquisition codes, 0 discovery-code duplicates.
- Source integrity: 0 missing `source_file`, 0 SHA-256 mismatches — **623/623**
  stored-text SHA pins verified.
- Provenance (614 new records): 0 wrong `discovery_source`, 0 URL mismatches,
  0 doc-id mismatches, 0 Doshisha-host source URLs, 0 wrong discovery statuses,
  0 unmatched discoveries. The 9 legacy records are LEGACY_PROVENANCE and are
  reported separately, not hidden.
- Phrase facts: 3,684/3,684 boolean comparisons match (each of 条例, 税, 税額,
  第一条/第1条, 課税, 納付/納入 recomputed for all 614 new records).
- Status/claims: 623/623 `ACQUIRED_MECHANICALLY_REVIEWED`, 0 formalization or
  proof claims.
- Discovery partition (sum 1,794): UNFETCHED 749, ACQUIRED 614, URL_MISSING 294,
  FETCH_FAILED 84, NO_CANDIDATE 41, NONCANONICAL 10, UNUSABLE 2. Each acquired
  code has exactly one acquisition (614/614); no fetch-failed or unusable code
  has one (86/86 clean).

## H/T/D/C/U
- H = a committed snapshot is official published text discovered via a
  non-authoritative index and pinned by SHA of the stored normalized text.
- T = full-coverage re-hashing, provenance cross-check, phrase recomputation,
  status and partition checks over both ledgers.
- D = PASS; 0 flags; 623/623 SHA, 3,684/3,684 facts, 1,794/1,794 partition.
- C = index authority and legal validity are separate; 9 legacy records use a
  different schema; human legal review remains 0.
- U = none for the mechanical axes within the persisted artifacts.
