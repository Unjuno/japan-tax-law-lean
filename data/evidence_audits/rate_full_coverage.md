# FULL-COVERAGE adversarial review — 割合を乗じて得た金額 (863 units)

Auditor: independent general subagent (session ses_dd77dcff8ffep8Dos1QlFOGmNV).
Read-only, non-sampled audit of all 863 units in `multiply_units.json`.
Script: `fullcov_rate_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 107/863; PASS for the remaining 756

All SHA pins (on-disk, task, INVENTORY, source_file), verbatim 乗じ phrase in
fragment and normalized full text, parsed-text contiguity, no 読替え marker and
the Lean family with zero forbidden tokens passed 863/863. Direction confirmed
756/863.

Flagged: COUNT_TIME 96 (multiplier is years/months/days/persons/items/tonnage,
not a rate), UNRESOLVED_NON_RATE 11. Full 107-ID list:
`D:\CodexData\Temp\opencode\goal208\flagged_ids_grouped.txt`.

## H/T/D/C/U
- H = 「Xに割合を乗じて得た金額」 is base × rate (as a quotient over denominator).
- T = full-coverage SHA, verbatim phrase, parsed-text contiguity, direction
  classification from fragment plus pinned full provision, Lean scan.
- D = PASS for 756 units; 107 flagged as count/time or unresolved multipliers.
- C = even for accepted units, base, numerator, denominator and any separate
  rounding are caller-established; no legal review performed.
- U = none for accepted units within the pinned clause.

Flagged units are BLOCKED with `ADVERSARIAL_RATE_FLAG` and receive no
adversarial axis. The other 756 receive `ADVERSARIAL_REVIEW` and
`FULLY_VERIFIED` by reuse of the kernel-proved `RateApplication` model and its
relational quotient spec.
