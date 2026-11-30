# FULL-COVERAGE final audit — §2 ordinance layer (1,310 + 1,794)

Auditor: independent general subagent (session ses_dd398413bffejYhUw3446ZiOus).
Read-only, non-sampled audit after the fourth acquisition batch: all 1,310
acquisition records (1,301 new-schema + 9 legacy) and all 1,794 discovery
records. Script: `D:\CodexData\Temp\opencode\goal208\audit_local_ordinance_layer.py`.
Not legal advice; not a completeness claim.

## Verdict: PASS (0 flags)

- Identity/codes: 1,310/1,310 valid `LOCAL-<lg_code>`, all within MIC targets,
  0 duplicate acquisition codes; 1,794 discovery codes unique and in MIC.
- Source integrity: 1,310/1,310 files exist, 1,310/1,310 stored-text SHA pins.
- Provenance (1,301 new records): 1,301/1,301 correct index label, URL match,
  doc-id match, status match; 0 Doshisha-host source URLs. 9 legacy records are
  LEGACY_PROVENANCE with a 7-key fact schema and are reported separately.
- Phrase facts: 7,806/7,806 boolean comparisons match. True counts: 条例 1,301,
  税 1,301, 税額 1,301, 第一条 1,004, 課税 1,301, 納付/納入 1,296.
- Status/claims: 1,310/1,310 `ACQUIRED_MECHANICALLY_REVIEWED`, 0 formalization
  or proof claims.
- Discovery partition sums 1,794: ACQUIRED 1,301, URL_MISSING 294, FETCH_FAILED
  137, NO_CANDIDATE 41, NONCANONICAL 10, UNFETCHED 7, UNUSABLE 4. Acquired codes
  one-to-one with new-schema acquisitions (1,301/1,301); fetch-failed/unusable
  codes 141 with 0 acquisitions.
- Acquired-code split: 18 prefectures + 1,283 municipalities (new-schema);
  with the 9 legacy municipalities the ledger's municipality-only count is
  1,292 of 1,794 targets. The two counts describe different populations.

## H/T/D/C/U
- H = each snapshot is official published text discovered via a non-authoritative
  index and pinned by SHA of the stored normalized text.
- T = full-coverage re-hashing, provenance cross-check, phrase recomputation,
  status/partition checks over both ledgers.
- D = PASS; 0 flags; 1,310/1,310 SHA, 7,806/7,806 facts, 1,794/1,794 partition.
- C = index authority and legal validity are separate; 9 legacy records use a
  different schema; human legal review remains 0.
- U = none for the mechanical axes within the persisted artifacts.
