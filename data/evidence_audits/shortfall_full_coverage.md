# FULL-COVERAGE adversarial review — 未満／未達しきい値 (270 units)

Auditor: independent general subagent (session ses_dd5f24d7bffenYO9du0bRh2Xuq).
Read-only, non-sampled audit of 262 `に満たない` + 8 `に達しない` units.
Script: `adversarial_shortfall_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 151/270; PASS for the remaining 119

SHA pin chain (INVENTORY + task + on-disk), cue verbatim, parsed-text
contiguity, no 読替え marker, and the Lean family (`below`, `below_spec`,
`atMost_of_below`, `below_boundary`, with original `specAtLeast`/`specExceeds`
blocks byte-identical to git HEAD; zero forbidden proof tokens) passed 270/270.

Direction was strict-below core for 265/270, but only 119/270 were clean
comparisons. Flag categories (multi-label): 114 rounding rules, 34 defined-term
labels, 5 procedural rules with no comparison, 2 cross-references to an
externally defined amount. All 151 flagged units are BLOCKED with
`ADVERSARIAL_SHORTFALL_FLAG`; the 119 genuine strict-below predicates are
promoted. Rationale: the 「端数」 cases are rounding rules whose comparison is
to a counting unit rather than a caller-established threshold; term labels and
procedural spans assert no local comparison; external-amount cases depend on a
value defined elsewhere.

## H/T/D/C/U
- H = 「XがYに満たない／達しない」 is `below(X,Y) = X < Y`.
- T = full-coverage SHA, verbatim cue, contiguity, direction classification
  from fragment plus pinned full provision, Lean spec-preservation scan.
- D = PASS 119/270; 151 flagged (rounding / label / procedural / xref).
- C = both operands are caller-established; no legal review performed.
- U = none for accepted units within the pinned clause.
