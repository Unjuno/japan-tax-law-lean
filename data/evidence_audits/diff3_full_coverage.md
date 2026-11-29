# FULL-COVERAGE adversarial review — 差額 (38 units)

Auditor: independent general subagent (session ses_dd6d37924ffeMuaEQNJohdST0q).
Read-only, non-sampled audit of all 38 units in `diff3_units.json`.
Script: `fullcov_diff3_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: PASS (38/38, 0 flags)

SHA pin chain, verbatim 「差額」 in fragment and normalized full text,
parsed-text contiguity, two-operand direction (`AとBとの差額`) with no
threshold/cross-reference/読替え context, no 読替え marker, and the Lean family
(`difference`, independent max−min `specDifference`, agreement/symmetry/
partition/self theorems, zero forbidden tokens) all passed 38/38.

Examples: 正常価格と不当廉売価格との差額, 基準輸入価格と課税価格との差額,
交換差金 (価額の差額).

## H/T/D/C/U
- H = 「AとBとの差額」 is the non-negative difference of two amounts.
- T = full-coverage SHA, verbatim token, contiguity, two-operand direction
  check against pinned full provision, Lean spec-independence scan.
- D = PASS on every axis, 0 failures, 0 flags.
- C = the two operands and any rate/cap on the result are caller-established;
  no legal review performed.
- U = none within the pinned clause; legal validity is a separate axis.

All 38 units receive `ADVERSARIAL_REVIEW` and `FULLY_VERIFIED` by audited
reuse of the kernel-proved `AmountDifference` model.
