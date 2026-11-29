# FULL-COVERAGE adversarial review — decimal half-up (210 units)

Auditor: independent general subagent (session ses_dd72794c9ffeTjEvAj6ZTq7eJN).
Read-only, non-sampled audit of all 210 units in `decleft_units.json`.
Script: `adversarial_decleft_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: PASS (210/210, 0 flags)

All SHA pins (on-disk/task/INVENTORY/source_file), verbatim 「小数点以下」 and
「四捨五入」 in fragment and normalized full text, parsed-text contiguity,
matching place phrase, half-up rule clause and operative cue, absence of
opposing 切り捨て/切り上げ and 読替え/cross-reference/definition contexts, and
the Lean family with a remainder-based independent spec and zero forbidden
tokens passed 210/210.

Diagnostic: one fragment is cut off mid-clause but still carries 四捨五入; the
pinned full provision supplies the complete rule, so direction was verified
from fragment plus full provision.

## H/T/D/C/U
- H = 「小数点以下N位未満の端数を四捨五入する」 is `roundHalfUp` at place N.
- T = full-coverage SHA, verbatim phrases, contiguity, place and direction
  consistency with negative controls, Lean spec-independence scan.
- D = PASS on every axis, 0 failures, 0 flags.
- C = value and scale are caller-established; no legal review performed.
- U = none within the pinned clause; legal validity is a separate axis.

All 210 units receive `ADVERSARIAL_REVIEW` and `FULLY_VERIFIED` by audited
reuse of the kernel-proved `DecimalPlaceRounding` model.
