# FULL-COVERAGE adversarial review — residual/excess tail (8 units)

Auditor: independent general subagent (session ses_dd766174affex60RsJVd0Lj5c1).
Read-only, non-sampled audit of all 8 units in `last_residual_units.json`.
Script: `audit_last8_residual_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: PASS (8/8, 0 flags)

SHA pins (INVENTORY/task/on-disk/source_file), verbatim 「控除した残額」 (3)
and 「を超える部分の額/金額」 (5) in fragment and normalized full text, parsed
text contiguity, direction A−B with negative controls, no 読替え marker and the
independent min-based Lean spec with zero forbidden tokens all passed 8/8.

## H/T/D/C/U
- H = these residual/excess clauses denote `max(0, A−B)`.
- T = full-coverage SHA, verbatim phrases, contiguity, directional negative
  controls, fragment marker scan, Lean spec-independence scan.
- D = PASS on every axis, 0 failures; kernel identity already proved.
- C = operands and surrounding computation are caller-established; no legal
  review performed.
- U = none within the pinned clauses; legal validity is a separate axis.

All 8 units receive `ADVERSARIAL_REVIEW` and `FULLY_VERIFIED` by audited reuse
of the kernel-proved `UnusedDeduction` model.
