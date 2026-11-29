# FULL-COVERAGE adversarial review — 控除した金額 (164 units)

Auditor: independent general subagent (session ses_dd7addc18ffe3vl6i1PG2anuru).
Read-only, non-sampled audit of all 164 units in `deducted_units.json`.
Script: `adversarial_deducted_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: PASS (164/164, 0 flags)

All SHA pins (on-disk, task, INVENTORY, source_file), verbatim `AからBを控除した
金額/額` in fragment and normalized full text, parsed-text contiguity, direction
A−B (0 reversals), no 読替え marker, and the independent min-based Lean spec with
zero forbidden tokens passed for every unit. 19 units contain explicit
clamp-to-zero cues consistent with `max(0, A−B)`.

Diagnostic: 36 fragments are split across `law_full_text` tree nodes (table
cells); raw-JSON containment is 128/164 while reader-joined full text is
164/164 — the reader is the correct audit surface.

## H/T/D/C/U
- H = 「AからBを控除した金額」 is the residual `max(0, A−B)`.
- T = full-coverage SHA, anchored A/B, parsed-text contiguity, direction,
  読替え scan, Lean token/spec-independence scan with negative controls.
- D = PASS on all checks, 0 failures, 0 flags.
- C = operands and surrounding computation are caller-established; no legal
  review performed.
- U = none within the pinned clause; legal validity is a separate axis.

All 164 units receive `ADVERSARIAL_REVIEW` and `FULLY_VERIFIED` by audited
reuse of the kernel-proved `UnusedDeduction` model.
