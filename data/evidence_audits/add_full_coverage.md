# FULL-COVERAGE adversarial review — 加算額 (104 units)

Auditor: independent general subagent (session ses_dd65204f9ffeBMl4u1rkyeQ5pl).
Read-only, non-sampled audit of all 104 units in `add_units.json`.
Script: `adversarial_add_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 14/104; PASS for the remaining 90

SHA pin chain, 加算 verbatim, parsed-text contiguity, no 読替え marker and the
Lean family (`addSurcharge`, independent `specAdd` by Nat.rec, kernel-proved
agreement/commutativity/zero/monotonicity, zero forbidden tokens) passed
104/104. Addition direction passed 90/104.

The 14 flagged units are NOT computed sums: 5 are purely procedural
(加算して納付/交付/支出 with no computed result) and 9 are cross-references to
an addition defined in another provision or a different operation (控除).
They are BLOCKED with `ADVERSARIAL_ADDITION_FLAG`; the 90 genuine
「XにYを加算した金額/額」 rules are promoted.

## H/T/D/C/U
- H = 「XにYを加算した金額」 is the Nat sum of two caller-established amounts.
- T = full-coverage SHA, verbatim, contiguity, direction classification from
  fragment plus pinned full provision, Lean spec-independence scan.
- D = PASS 90/104; 14 flagged as procedural or cross-referential.
- C = the two operands are caller-established; no legal review performed.
- U = none for accepted units within the pinned clause.
