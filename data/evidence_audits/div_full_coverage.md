# FULL-COVERAGE adversarial review — 整数除算（で除し）(83 units)

Auditor: independent general subagent (session ses_dd5ca1849ffeaRo4unD3KRQxYU).
Read-only, non-sampled audit of all 83 units in `div_units.json`.
Script: `div_source_fidelity_audit.py`. Not legal advice; not a completeness claim.

## Verdict: FAIL for 19/83; PASS for the remaining 64

SHA pin chain (INVENTORY + task + on-disk), cue verbatim, parsed-text
contiguity, no 読替え marker in fragment, the Lean family (divide,
specQuotient, divide_satisfies_spec, quotient_unique, zero forbidden tokens)
and the successful 699-job build all passed 83/83. Direction passed 64/83.

Flagged units: 17 `READ_SUBST_QUOTE` (the で除し text is a quoted 字句 inside a
とあるのは…とする substitution table in the pinned full provision; the
fragment-level cue filter could not see it), 1 `DIVISOR_NOT_COUNT`
(`3e75f3a9e8d8`: divisor is a road length in km, not a positive integer count),
and 1 `CROSS_REF_DIVISOR` (`dee1b3a48682`: divisor only referenced as
第九項第一号ロに掲げる月数). They are BLOCKED with `ADVERSARIAL_DIVISION_FLAG`.

## H/T/D/C/U
- H = 「Aを正の整数カウントBで除して得た額/数」 is the floor quotient
  `divide(A,B)`, uniquely characterized by the division algorithm.
- T = full-coverage SHA, verbatim cue, contiguity, direction classification
  from fragment plus pinned full provision (with substitution detection),
  Lean spec-independence scan and build-log confirmation.
- D = PASS 64/83; 19 flagged (17 substitution quotes, 1 length divisor,
  1 external divisor reference).
- C = the dividend, positive count divisor and remainder/rounding rules are
  caller-established; no legal review performed.
- U = none for accepted units within the pinned clause.
