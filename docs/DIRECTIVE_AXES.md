# Directive §2 — separately tracked verification axes (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/directive_axes.py`.

Eight technical axes are tracked separately; full technical evidence does NOT establish human legal review or whole-article coverage. COMPUTABLE_SLICE_ONLY units are never counted as whole-article norms.

- normative units: 396854
- expanded units (with committed evidence): 624
- independent human legal review axis: `LEGAL_REVIEW_PENDING` (never auto-satisfied)

| axis | achieved units | remaining units |
|---|---:|---:|
| SOURCE_ACQUIRED | 624 | 396230 |
| VERSION_PINNED | 624 | 396230 |
| STRUCTURE_IDENTIFIED | 622 | 396232 |
| NORM_DECOMPOSED | 623 | 396231 |
| NORMS_FORMALIZED | 624 | 396230 |
| SPEC_IMPL_CORRESPONDENCE | 624 | 396230 |
| BOUNDARY_CHECKED | 624 | 396230 |
| SOURCE_AUDITED | 624 | 396230 |

## Normative detail categories recorded separately

Conditions, exceptions, effects, delegations, periods, amounts,
rounding and enforcement dates are recorded in independent fields
(data/DIRECTIVE_AXES.json), never merged into one generic blob.

- conditions: 503 units
- exceptions: 131 units
- effects: 218 units
- delegations: 91 units
- periods: 81 units
- amounts: 155 units
- rounding: 20 units
- enforcement_dates: 11 units

## Reading this ledger

A unit reaching the old `FULLY_VERIFIED` headline is recorded here with all eight technical axes achieved, but it may still be a `COMPUTABLE_SLICE_ONLY` model of a single clause. That is NOT a whole-article or whole-law claim.

Human legal review is a distinct axis. Technical proof, kernel attestation and mechanical source re-extraction cannot advance it; only a recorded human decision can.

Detailed per-unit rows (law id, revision, article, coordinates, scope kind and all nine states) are in `data/DIRECTIVE_AXES.json`.
