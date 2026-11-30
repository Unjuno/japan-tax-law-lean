# FULL-COVERAGE adversarial review — 差し引いた残存数量 (5 units)

Auditor: independent general subagent (session ses_dd63f7f3effeFBsN5iNQuTngn1).
Read-only, non-sampled audit of all 5 units in `sub4_units.json`.
Script: `audit_sub4_adversarial.py`. Not legal advice; not a completeness claim.

## Verdict: FAIL for 1/5; PASS for the remaining 4

SHA pin chain, 差し引いた verbatim, parsed-text contiguity, no 読替え marker and
the Lean family (`undeducted`, independent min-based `specUndeducted`,
non-`rfl` `undeducted_agrees`, zero forbidden tokens) passed 5/5. Direction
passed 4/5.

The flagged unit `c1a905f59cd9` (329M50000002023 第2条) defines a shortfall
(下回る額) from `交付すべき額 − 減額する額` going negative — the inverted
operand order relative to the modeled `deduction − base` residual. It is
BLOCKED with `ADVERSARIAL_RESIDUAL_FLAG`; the 4 canonical
「割当数量から輸入数量を差し引いた数量」 units are promoted.

## H/T/D/C/U
- H = 「XからYを差し引いた残存数量」 is `max(0, X − Y)`.
- T = full-coverage SHA, verbatim phrase, contiguity, direction check against
  pinned full provision, Lean spec-independence scan.
- D = PASS 4/5; 1 flagged as inverted shortfall phrasing.
- C = operands are caller-established; no legal review performed.
- U = none for accepted units within the pinned clause.
