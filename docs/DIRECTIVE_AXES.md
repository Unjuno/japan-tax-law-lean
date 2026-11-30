# Directive §2 — separately tracked verification axes (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/directive_axes.py`.

Eight technical axes are tracked separately; full technical evidence does NOT establish human legal review or whole-article coverage. COMPUTABLE_SLICE_ONLY units are never counted as whole-article norms.

- normative units: 396854
- expanded units (with committed evidence): 1402
- independent human legal review axis: `LEGAL_REVIEW_PENDING` (never auto-satisfied)

| axis | achieved units | remaining units |
|---|---:|---:|
| SOURCE_ACQUIRED | 1402 | 395452 |
| VERSION_PINNED | 1402 | 395452 |
| STRUCTURE_IDENTIFIED | 1396 | 395458 |
| NORM_DECOMPOSED | 1401 | 395453 |
| NORMS_FORMALIZED | 1402 | 395452 |
| SPEC_IMPL_CORRESPONDENCE | 1402 | 395452 |
| BOUNDARY_CHECKED | 1402 | 395452 |
| SOURCE_AUDITED | 1402 | 395452 |

## Normative detail categories recorded separately

Conditions, exceptions, effects, delegations, periods, amounts,
rounding and enforcement dates are recorded in independent fields
(data/DIRECTIVE_AXES.json), never merged into one generic blob.

- conditions: 1129 units
- exceptions: 247 units
- effects: 483 units
- delegations: 216 units
- periods: 149 units
- amounts: 344 units
- rounding: 29 units
- enforcement_dates: 32 units

## Reading this ledger

A unit reaching the old `FULLY_VERIFIED` headline is recorded here with all eight technical axes achieved, but it may still be a `COMPUTABLE_SLICE_ONLY` model of a single clause. That is NOT a whole-article or whole-law claim.

Human legal review is a distinct axis. Technical proof, kernel attestation and mechanical source re-extraction cannot advance it; only a recorded human decision can.

Detailed per-unit rows (law id, revision, article, coordinates, scope kind and all nine states) are in `data/DIRECTIVE_AXES.json`.
