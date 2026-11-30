# FULL-COVERAGE adversarial review — 未満しきい値 (193 units)

Auditor: independent general subagent (session ses_dd186fd12ffeeAvhud1rNnnc6W).
Read-only, non-sampled audit of all 193 units in `below2_units.json`.
Not legal advice; not a completeness claim.

## Verdict: FAIL for 2/193; PASS for the remaining 191

SHA pins, cue verbatim, parsed-text contiguity, no 読替え marker, and the Lean
family (`below`, `below_spec`, `atMost_of_below`, `below_boundary`, preserved
original `specAtLeast`/`specExceeds` blocks, zero forbidden tokens) passed
193/193. Direction passed 191/193.

The 2 flagged units (`de41bb117fc3`, `1295d5b8975d`) are rounding rules
(端数) rather than strict-below eligibility predicates and are BLOCKED with
`ADVERSARIAL_BELOW2_FLAG`; the 191 genuine 「X未満」 predicates are promoted.

## H/T/D/C/U
- H = 「XがT未満」 is `below(X,T) = X < T`.
- T = full-coverage SHA, verbatim cue, contiguity, direction check against
  pinned full provision, Lean spec-preservation scan.
- D = PASS 191/193; 2 flagged as rounding rules.
- C = both operands are caller-established; no legal review performed.
- U = none for accepted units within the pinned clause.
