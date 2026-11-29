# FULL-COVERAGE adversarial review — 算出上限 (43 units)

Auditor: independent general subagent (session ses_dd69e2373ffellZxaM8bg3nmHT).
Read-only, non-sampled audit of all 43 units in `multiple_units.json`.
Script: `fullcov_computedcap_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 31/43; PASS for the remaining 12

SHA pin chain, factor+倍 verbatim, parsed-text contiguity, no 読替え marker
and the Lean family (`computedCap`, independent if-spec, bounds/monotonicity,
zero forbidden tokens) passed 43/43. Cap direction passed only 12/43.

The 31 flagged units are NOT caps at factor×base: 23 are lower-bound/trigger
conditions, 9 comparison-method rules, 6 decimal-factor mismatches (actual
一・五倍 vs captured 五), 4 cross-reference exclusions, 4 physical
descriptions, 2 arithmetic-ratio formulas and 2 fixed-amount caps (categories
overlap). They are BLOCKED with `ADVERSARIAL_CAP_FLAG`; the 12 genuine
「N倍を超える場合はN倍とする」 caps are promoted.

## H/T/D/C/U
- H = 「N倍を超える場合はN倍とする」 is `min(amount, factor*base)`.
- T = full-coverage SHA, verbatim factor, contiguity, cap-direction check
  against pinned full provision, Lean spec-independence scan.
- D = PASS 12/43; 31 flagged as non-cap contexts.
- C = factor and base are caller-established; no legal review.
- U = none for accepted units within the pinned clause.
