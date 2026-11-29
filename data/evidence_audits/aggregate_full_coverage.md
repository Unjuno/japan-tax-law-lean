# FULL-COVERAGE adversarial review — 合計額/合算額 (1,190 units)

Auditor: independent general subagent (session ses_dd79798b5ffeSY0ublNQKSHhM4).
Read-only, non-sampled audit of all 1,190 units in `aggregate_units.json`.
Script: `fullcov_aggregate_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 34/1,190; PASS for the remaining 1,156

| Check | Result |
|---|---|
| SHA pin, unique IDs, source_file | 1,190/1,190 |
| 合計額/合算額 verbatim in fragment and normalized full text | 1,190/1,190 |
| Fragment contiguous via `make_full_text_reader(task)` | 1,190/1,190 |
| No 読替え marker in fragment | 1,190/1,190 |
| Lean family intact; independent foldr spec; zero forbidden tokens | PASS |
| **Aggregation direction** | **1,156/1,190** |

Flagged: CAP_COMPARISON 28, CROSS_REFERENCE 3, READ_SUBSTITUTION 3.
Full 34-ID list: `D:\CodexData\Temp\opencode\goal208\aggregate_flagged_ids.txt`.
CAP_COMPARISON units use the total only in a cap/residual comparison without
showing component aggregation; CROSS_REFERENCE units point to a total defined
elsewhere; READ_SUBSTITUTION units quote substituted text.

## H/T/D/C/U
- H = 「合計額/合算額」 combines component amounts into a total (list sum).
- T = full-coverage SHA, verbatim phrase, parsed-text contiguity, direction
  classification from fragment plus pinned full provision, Lean scan.
- D = PASS for 1,156 units; 34 flagged as non-aggregating.
- C = component lists, caps and rounding are caller-established; no legal
  review performed.
- U = none for accepted units within the pinned clause.

Flagged units are BLOCKED with `ADVERSARIAL_AGGREGATION_FLAG` and receive no
adversarial axis. The other 1,156 receive `ADVERSARIAL_REVIEW` and
`FULLY_VERIFIED` by reuse of the kernel-proved `AggregateAmounts` model.
