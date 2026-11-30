# FULL-COVERAGE adversarial review — 金額未満閾値 (16 units)

Auditor: independent general subagent (session ses_dd61553d4ffesKrZ50D70cdNdk).
Read-only, non-sampled audit of all 16 units in `below_units.json`.
Script: `adversarial_below_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 2/16; PASS for the remaining 14

SHA pin chain, 「円未満」 verbatim, parsed-text contiguity, no 読替え marker and
the Lean family (`below`, `below_spec`, `atMost_of_below`, `below_boundary`,
with original `specAtLeast`/`specExceeds` blocks byte-identical to HEAD) passed
16/16. Below-direction passed 14/16.

The 2 flagged units are not eligibility predicates: `b30e4f463a3e` is a
rounding rule (千円未満の端数金額を控除) and `4be520042bc7` is a lower-bound
floor rule (帳簿価額が一円未満となる場合も一円以上を付する). They are BLOCKED
with `ADVERSARIAL_BELOW_FLAG`; the 14 genuine 「X円未満」 predicates are promoted.

## H/T/D/C/U
- H = 「金額がX円未満」 is the strict-below predicate `amount < X`.
- T = full-coverage SHA, verbatim phrase, contiguity, direction check against
  pinned full provision, Lean spec-independence/preservation scan.
- D = PASS 14/16; 2 flagged as rounding/floor rules.
- C = the threshold is caller-established; no legal review performed.
- U = none for accepted units within the pinned clause.
