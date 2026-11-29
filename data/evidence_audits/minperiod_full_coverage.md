# FULL-COVERAGE adversarial review — 月数最低一月ルール (10 units)

Auditor: independent general subagent (session ses_dd7495e68ffeWxxjQCyABsRp9j).
Read-only, non-sampled audit of all 10 units in `monthcount_units.json`.
Script: `fullcov_minperiod_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 2/10; PASS for the remaining 8

SHA pins (INVENTORY/task/on-disk), source_file, fragment contiguity, no
cross-reference/definition/rewrite markers and the Lean family (max 1 n,
independent zero-case spec, agrees/positive/idempotent, zero forbidden tokens)
passed 10/10. Phrase, direction and truncation cues passed 8/10.

The two flagged units (`f3350f50b687` 第321条, `6313d94a57a6` 第365条) do not
state 「一月に満たない」; they use a different 14/15-day threshold
(十四日以下は切り捨て、十五日以上は一月とする). They are BLOCKED with
`ADVERSARIAL_PERIOD_FLAG` and receive no adversarial axis. The other 8 match
the minimum-one-month rule and are promoted.

## H/T/D/C/U
- H = 「一月に満たないときは一月とし、端数は切り捨てる」 is `max 1 n`.
- T = full-coverage SHA, verbatim phrase, parsed-text contiguity, direction and
  truncation cues with negative controls, Lean spec-independence scan.
- D = PASS 8/10; 2 units use a different rounding rule.
- C = the calendar computation of n is caller-established; no legal review.
- U = none for accepted units within the pinned clause.
