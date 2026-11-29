# FULL-COVERAGE adversarial review — 小数点以下切り上げ (7 units)

Auditor: independent general subagent (session ses_dd716c503ffeI24r0Zr2KoP74X).
Read-only, non-sampled audit of all 7 units in `ceil_units.json`.
Script: `fullcov_ceil_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: PASS (7/7, 0 flags)

SHA pins (INVENTORY/task/on-disk/source_file), verbatim 「小数点以下」 and
「切り上げ」 in fragment and normalized full text, parsed-text contiguity,
round-up direction with no 四捨五入/切り捨て, no 読替え marker, and the Lean
family (`roundUp`, `ceilDiv`, remainder-based `specRoundUp`, kernel-proved
`roundUp_agrees`, zero forbidden tokens) all passed 7/7.

One unit uses 「小数点以下二位未満の端数…切り上げる」; the other six use
「小数点以下二位まで算出し、三位以下を切り上げたところによる」 — all round up.

## H/T/D/C/U
- H = these clauses round a value up at a decimal place (`roundUp`).
- T = full-coverage SHA, verbatim phrases, contiguity, direction with negative
  cues, fragment marker scan, Lean spec-independence scan.
- D = PASS on every axis, 0 failures.
- C = value and scale are caller-established; no legal review performed.
- U = none within the pinned clause; legal validity is a separate axis.

All 7 units receive `ADVERSARIAL_REVIEW` and `FULLY_VERIFIED` by audited reuse
of the extended kernel-proved `DecimalPlaceRounding` model.
