# Directive §2 — separately tracked verification axes (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/directive_axes.py`.

Eight technical axes are tracked separately; full technical evidence does NOT establish human legal review or whole-article coverage. COMPUTABLE_SLICE_ONLY units are never counted as whole-article norms.

- normative units: 396854
- expanded units (with committed evidence): 1430
- independent human legal review axis: `LEGAL_REVIEW_PENDING` (never auto-satisfied)

| axis | achieved units | remaining units |
|---|---:|---:|
| SOURCE_ACQUIRED | 1430 | 395424 |
| VERSION_PINNED | 1430 | 395424 |
| STRUCTURE_IDENTIFIED | 1424 | 395430 |
| NORM_DECOMPOSED | 1429 | 395425 |
| NORMS_FORMALIZED | 1430 | 395424 |
| SPEC_IMPL_CORRESPONDENCE | 1430 | 395424 |
| BOUNDARY_CHECKED | 1430 | 395424 |
| SOURCE_AUDITED | 1430 | 395424 |

## Normative detail categories recorded separately

Conditions, exceptions, effects, delegations, periods, amounts,
rounding and enforcement dates are recorded in independent fields
(data/DIRECTIVE_AXES.json), never merged into one generic blob.

- conditions: 1145 units
- exceptions: 251 units
- effects: 454 units
- delegations: 234 units
- periods: 151 units
- amounts: 339 units
- rounding: 29 units
- enforcement_dates: 33 units

## Reading this ledger

A unit reaching the old `FULLY_VERIFIED` headline is recorded here with all eight technical axes achieved, but it may still be a `COMPUTABLE_SLICE_ONLY` model of a single clause. That is NOT a whole-article or whole-law claim.

Human legal review is a distinct axis. Technical proof, kernel attestation and mechanical source re-extraction cannot advance it; only a recorded human decision can.

Detailed per-unit rows (law id, revision, article, coordinates, scope kind and all nine states) are in `data/DIRECTIVE_AXES.json`.
