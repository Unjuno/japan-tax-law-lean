# FULL-COVERAGE adversarial review — 数量下限（以上）(672 units)

Auditor: independent general subagent (session ses_dd5b259daffeM76gtW7ucRzsm8).
Read-only, non-sampled audit of all 672 units in `ijo_units.json`.
Script: `audit_ijo_full.py`, report `ijo_full_audit_report.txt`.
Not legal advice; not a completeness claim.

## Verdict: FAIL for 2/672; PASS for the remaining 670

SHA pin chain (INVENTORY + task + unit + on-disk), numeric-cue verbatim,
parsed-text contiguity, no 読替え marker in fragment, and the Lean family
(`atLeast`, min-based independent `specAtLeast`, `atLeast_agrees`,
`min_eq_iff_le`, preserved independent `specExceeds`, zero forbidden tokens,
byte-clean files) all passed 672/672. Direction passed 670/672.

The 2 flagged units (`be31bee0401a`, `6ab692704b5e`) place 「〇・八以上のもの」
inside quoted とあるのは… text being replaced by a read-substitution; they are
not standalone lower-bound predicates. They are BLOCKED with
`ADVERSARIAL_LOWER_COUNT_FLAG`; the 670 genuine count/amount lower bounds are
promoted.

## H/T/D/C/U
- H = 「N以上の…」 is the predicate `atLeast(count,N) = N ≤ count`.
- T = full-coverage SHA, verbatim numeric cue, contiguity, direction check
  against pinned full provision (including substitution context), Lean
  spec-preservation scan.
- D = PASS 670/672; 2 flagged as read-substitution quotations.
- C = the counted objects and threshold value are caller-established; no legal
  review performed.
- U = none for accepted units within the pinned clause.
