# FULL-COVERAGE adversarial review — 控除後金額 (67 units)

Auditor: independent general subagent (session ses_dd3672dbcffeyv2ZMnj6ExFFJ0).
Read-only, non-sampled audit of all 67 units in `net3_units.json`, assigned to
`JapanTaxLaw/FixedDeductions*.lean`. Scripts: `net3_fixed_source_fidelity_audit.py`.
Not legal advice; not a completeness claim.

## Verdict: FAIL for 5/67; PASS for the remaining 62

SHA pins (4-way), 「控除」 verbatim in fragment and normalized pinned raw
bytes, raw contiguity, and the Lean family (min-based independent
`specFixedDeduction`, kernel-proved agreement, zero forbidden tokens) passed
67/67. Direction passed 65/67 with no 読替え marker in fragment for 64/67.

Flagged (BLOCKED with `ADVERSARIAL_NET_FLAG`):
- 2 units with 読み替え inside the operand clause (`967c8fdc79ff`,
  `c876a42ac221`);
- 3 units with 読替え/読み替え inside the fragment (`dd4c76429407`,
  `4e285b95d6db`, `a311f9efaf74`).
All other 62 units have a genuine `AからBを控除した金額/額/残額` clause (65
verified operand pairs, 39 distinct) and are promoted.

## H/T/D/C/U
- H = 「AからBを控除した金額」 is `fixedDeduction(A,B) = A − B` clamped at zero.
- T = full-coverage SHA, cue verbatim, raw-byte contiguity, direction and
  read-substitution detection in ±220-char pinned raw context, Lean check.
- D = PASS 62/67; 5 flagged as read-substitution contexts.
- C = operands and eligibility rules are caller-established; no legal review.
- U = none for accepted units within the pinned clause.
