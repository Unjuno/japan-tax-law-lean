# Directive §2 — separately tracked verification axes (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/directive_axes.py`.

Eight technical axes are tracked separately; full technical evidence does NOT establish human legal review or whole-article coverage. COMPUTABLE_SLICE_ONLY units are never counted as whole-article norms.

- normative units: 396854
- expanded units (with committed evidence): 1369
- independent human legal review axis: `LEGAL_REVIEW_PENDING` (never auto-satisfied)

| axis | achieved units | remaining units |
|---|---:|---:|
| SOURCE_ACQUIRED | 1369 | 395485 |
| VERSION_PINNED | 1369 | 395485 |
| STRUCTURE_IDENTIFIED | 1363 | 395491 |
| NORM_DECOMPOSED | 1368 | 395486 |
| NORMS_FORMALIZED | 1369 | 395485 |
| SPEC_IMPL_CORRESPONDENCE | 1369 | 395485 |
| BOUNDARY_CHECKED | 1369 | 395485 |
| SOURCE_AUDITED | 1369 | 395485 |

## Normative detail categories recorded separately

Conditions, exceptions, effects, delegations, periods, amounts,
rounding and enforcement dates are recorded in independent fields
(data/DIRECTIVE_AXES.json), never merged into one generic blob.

- conditions: 1112 units
- exceptions: 241 units
- effects: 437 units
- delegations: 210 units
- periods: 143 units
- amounts: 332 units
- rounding: 28 units
- enforcement_dates: 31 units

## Reading this ledger

A unit reaching the old `FULLY_VERIFIED` headline is recorded here with all eight technical axes achieved, but it may still be a `COMPUTABLE_SLICE_ONLY` model of a single clause. That is NOT a whole-article or whole-law claim.

Human legal review is a distinct axis. Technical proof, kernel attestation and mechanical source re-extraction cannot advance it; only a recorded human decision can.

Detailed per-unit rows (law id, revision, article, coordinates, scope kind and all nine states) are in `data/DIRECTIVE_AXES.json`.
