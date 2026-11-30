# FULL-COVERAGE adversarial review — 金額上限（円以下）(209 units)

Auditor: independent general subagent (session ses_dd629e2d2ffevkd1xHOhF17vEK).
Read-only, non-sampled audit of all 209 units in `upper_units.json`.
Script: `fullcov_upper_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: PASS (209/209, 0 flags)

SHA pin chain, 「円以下」 verbatim, parsed-text contiguity, upper-bound
direction (209/209 `UPPER_AMOUNT`), no 読替え marker, and the Lean family all
passed. The original `specAtLeast`/`specExceeds` independent min/subtraction
specs were verified byte-identical to git HEAD after the extension; new
`atMost`/`below` direct-comparison predicates and their boundary/order laws are
present; zero forbidden proof tokens.

Rate-table bands (`X円以下の金額百分のY`) were checked and are amount bands, not
percentage-only bands. Duration caps always co-occur with a monetary cap.

## H/T/D/C/U
- H = 「課税価格が…X円以下のもの」 is the predicate `amount ≤ X`.
- T = full-coverage SHA, verbatim token, contiguity, direction classification
  with negative controls, Lean spec-independence and preservation check.
- D = PASS on every axis, 0 failures, 0 flagged units.
- C = the threshold value and surrounding table logic are caller-established;
  no legal review performed.
- U = none within the pinned clause; legal validity is a separate axis.

All 209 units receive `ADVERSARIAL_REVIEW` and `FULLY_VERIFIED` by audited
reuse of the extended kernel-proved `MoneyThresholds` model.
