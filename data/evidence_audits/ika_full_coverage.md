# FULL-COVERAGE adversarial review — 数量上限（以下）(19 units)

Auditor: independent general subagent (session ses_dd15b2612ffew6p2at6yvuZIGo).
Read-only, non-sampled audit of all 19 units in `ika_units.json`.
Script: `adversarial_ika_source_fidelity.py`.
Not legal advice; not a completeness claim.

## Verdict: FAIL for 11/19; PASS for the remaining 8

SHA pins, cue verbatim, parsed-text contiguity, no 読替え marker, and the Lean
family (`atMost`, `atMost_spec`, `atMost_of_below`, `atMost_boundary`, preserved
original independent spec blocks, zero forbidden tokens) passed 19/19. Direction
passed 8/19.

The 11 flagged units are ratio/decimal comparisons (e.g. 百分の五十以下,
百分の五以下) rather than integer/count limits, so they are outside the
modeled Nat `atMost` scope. They are BLOCKED with `ADVERSARIAL_UPPER_COUNT_FLAG`;
the 8 genuine integer/count upper limits are promoted.

## H/T/D/C/U
- H = 「XがT以下」 is `atMost(X,T) = X ≤ T`.
- T = full-coverage SHA, verbatim cue, contiguity, direction check against
  pinned full provision, Lean spec-preservation scan.
- D = PASS 8/19; 11 flagged as ratio/decimal comparisons.
- C = both operands are caller-established integers; no legal review performed.
- U = none for accepted units within the pinned clause.
