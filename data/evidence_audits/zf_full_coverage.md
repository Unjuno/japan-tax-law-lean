# FULL-COVERAGE adversarial review — 零下限ルール (59 units)

Auditor: independent general subagent (session ses_dd6b7913bffe9ArGs0A601uPFS).
Read-only, non-sampled audit of all 59 units in `clamp_final.json`.
Script: `adversarial_clamp_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 30/59; PASS for the remaining 29

SHA pin chain, cue verbatim, parsed-text contiguity, no 読替え marker and the
Lean family (`clampZero`, conditional `specClampZero`, agreement/nonneg/
idempotent, zero forbidden tokens) passed 59/59. Independent floor-direction
confirmed only 29/59.

The 30 flagged units are NOT floor-at-zero rules: 16 define a shortfall
(「零を下回る場合のその下回る額」), 13 are bare zero assignments or
cross-references, and 1 is a bare 零未満 case condition. They are BLOCKED with
`ADVERSARIAL_FLOOR_FLAG` and receive no adversarial axis. The 29 genuine
「零を下回る場合は零とする／負数は零とする」 rules are promoted.

## H/T/D/C/U
- H = 「零を下回る場合には零とする」 is `clampZero` on an Int amount.
- T = full-coverage SHA, verbatim cue, contiguity, floor-direction check
  against pinned full provision, Lean spec-independence scan.
- D = PASS 29/59; 30 flagged as non-floor contexts.
- C = the amount computation is caller-established; no legal review.
- U = none for accepted units within the pinned clause.
