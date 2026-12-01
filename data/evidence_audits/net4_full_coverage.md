# FULL-COVERAGE adversarial review — 控除後金額 (38 units)

Auditor: independent general subagent (session ses_dd03eb9b0ffewnZ7NGTTA3IszI).
Read-only, non-sampled audit of all 38 units in `net4_units.json`.
Not legal advice; not a completeness claim.

## Verdict: FAIL for 8/38; PASS for the remaining 30

SHA pins, cue verbatim, raw-byte contiguity, no 読替え marker in fragment, and the
Lean family (`fixedDeduction`, min-based independent `specFixedDeduction`,
kernel-proved agreement, zero forbidden tokens) passed 38/38. Direction passed
30/38.

Flagged (BLOCKED with `ADVERSARIAL_NET_FLAG`):
- 1 unit with a competing operation (`2299e3af4029`);
- 7 units with a defined-term label (`371979b74556`, `60e5edc1b89b`,
  `6ab9cfba9ca7`, `707d1bb7b012`, `3e97e3eb2dfc`, `529cc5313bb4`,
  `760d4396bdc9`).
The other 30 units have a genuine `AからBを控除` clause (30 verified operand
pairs, 27 distinct) and are promoted.

## H/T/D/C/U
- H = 「AからBを控除した金額」 is `fixedDeduction(A,B) = A − B` clamped at zero.
- T = full-coverage SHA, cue verbatim, raw-byte contiguity, direction and
  defined-term detection in ±220-char pinned raw context, Lean check.
- D = PASS 30/38; 8 flagged.
- C = operands and eligibility rules are caller-established; no legal review.
- U = none for accepted units within the pinned clause.
