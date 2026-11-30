# FULL-COVERAGE adversarial review — 超過（〜を超える）(10 units)

Auditor: independent general subagent (session ses_dd59c3e8effe8z3gTShIbs0RX2).
Read-only, non-sampled audit of all 10 units in `choka_units.json`.
Script: `choka_source_fidelity_audit.py`. Not legal advice; not a completeness claim.

## Verdict: FAIL for 1/10; PASS for the remaining 9

SHA pin chain, cue verbatim, parsed-text contiguity, no 読替え marker, and the
Lean family (`exceeds`, independent subtraction-based `specExceeds`,
`exceeds_agrees`, preserved independent `specAtLeast`, zero forbidden proof
tokens) passed 10/10. Direction passed 9/10.

The flagged unit `aa508ad7157c` (351M50000008035 第3条) compares a 割合 against
the decimal `１．００`; it is not a Nat quantity above an integer threshold and
is therefore outside the modeled scope. It is BLOCKED with
`ADVERSARIAL_EXCEED_FLAG`; the 9 genuine count/amount strict-exceed predicates
are promoted.

## H/T/D/C/U
- H = 「XがTを超える」 is `exceeds(X,T) = T < X`.
- T = full-coverage SHA, verbatim cue, contiguity, direction classification
  from fragment plus pinned full provision, Lean spec-preservation scan.
- D = PASS 9/10; 1 flagged as decimal-ratio comparison.
- C = threshold and subject are caller-established integers; no legal review.
- U = none for accepted units within the pinned clause.
