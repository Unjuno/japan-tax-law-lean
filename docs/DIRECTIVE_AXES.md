# Directive §2 — separately tracked verification axes (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/directive_axes.py`.

Eight technical axes are tracked separately; full technical evidence does NOT establish human legal review or whole-article coverage. COMPUTABLE_SLICE_ONLY units are never counted as whole-article norms.

- normative units: 396854
- expanded units (with committed evidence): 1024
- independent human legal review axis: `LEGAL_REVIEW_PENDING` (never auto-satisfied)

| axis | achieved units | remaining units |
|---|---:|---:|
| SOURCE_ACQUIRED | 1024 | 395830 |
| VERSION_PINNED | 1024 | 395830 |
| STRUCTURE_IDENTIFIED | 1020 | 395834 |
| NORM_DECOMPOSED | 1018 | 395836 |
| NORMS_FORMALIZED | 1024 | 395830 |
| SPEC_IMPL_CORRESPONDENCE | 1024 | 395830 |
| BOUNDARY_CHECKED | 1015 | 395839 |
| SOURCE_AUDITED | 1018 | 395836 |

## Normative detail categories recorded separately

Conditions, exceptions, effects, delegations, periods, amounts,
rounding and enforcement dates are recorded in independent fields
(data/DIRECTIVE_AXES.json), never merged into one generic blob.

- conditions: 858 units
- exceptions: 168 units
- effects: 328 units
- delegations: 146 units
- periods: 117 units
- amounts: 300 units
- rounding: 27 units
- enforcement_dates: 15 units

## Reading this ledger

A unit reaching the old `FULLY_VERIFIED` headline is recorded here with all eight technical axes achieved, but it may still be a `COMPUTABLE_SLICE_ONLY` model of a single clause. That is NOT a whole-article or whole-law claim.

Human legal review is a distinct axis. Technical proof, kernel attestation and mechanical source re-extraction cannot advance it; only a recorded human decision can.

Detailed per-unit rows (law id, revision, article, coordinates, scope kind and all nine states) are in `data/DIRECTIVE_AXES.json`.
