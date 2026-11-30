# FULL-COVERAGE adversarial review — 控除後金額（AからBを控除した金額）(6 units)

Auditor: independent general subagent (session ses_dd389aa83ffey70s9ck6y0Z7M1).
Read-only, non-sampled audit of all 6 units in `net2_units.json`, assigned to
`JapanTaxLaw/FixedDeductions*.lean`. Script: `net2_fixed_deductions_audit.py`.
Not legal advice; not a completeness claim.

## Verdict: PASS (6/6, 0 flags)

Because the fragments are truncated, direction was verified from a ±220-char
window of the PINNED RAW source bytes, not only from the parsed reader.
SHA pins (4-way: INVENTORY/task/record/on-disk), cue verbatim in fragment and
raw bytes, raw contiguity, genuine `AからBを控除した金額/額/残額` direction,
no 読替え marker, and the Lean family (`fixedDeduction`, min-based independent
`specFixedDeduction`, kernel-proved `fixedDeduction_agrees`, zero forbidden
tokens) all passed 6/6.

Six operand pairs were extracted and recorded in the audit report JSON. No
cross-reference-only clause or competing operation was found.

## H/T/D/C/U
- H = 「AからBを控除した金額」 is `fixedDeduction(A,B) = A − B` clamped at zero.
- T = full-coverage SHA, verbatim cue, raw-byte contiguity, direction from the
  pinned raw context, Lean spec-independence and forbidden-token scan.
- D = PASS 6/6; 0 flagged units.
- C = the two operands and all surrounding eligibility rules are
  caller-established; no legal review performed.
- U = none for accepted units within the pinned clause.
