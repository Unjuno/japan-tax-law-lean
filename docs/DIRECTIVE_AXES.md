# Directive §2 — separately tracked verification axes (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/directive_axes.py`.

Eight technical axes are tracked separately; full technical evidence does NOT establish human legal review or whole-article coverage. COMPUTABLE_SLICE_ONLY units are never counted as whole-article norms.

- normative units: 396854
- expanded units (with committed evidence): 1017
- independent human legal review axis: `LEGAL_REVIEW_PENDING` (never auto-satisfied)

| axis | achieved units | remaining units |
|---|---:|---:|
| SOURCE_ACQUIRED | 1017 | 395837 |
| VERSION_PINNED | 1017 | 395837 |
| STRUCTURE_IDENTIFIED | 1013 | 395841 |
| NORM_DECOMPOSED | 1011 | 395843 |
| NORMS_FORMALIZED | 1017 | 395837 |
| SPEC_IMPL_CORRESPONDENCE | 1008 | 395846 |
| BOUNDARY_CHECKED | 1007 | 395847 |
| SOURCE_AUDITED | 1010 | 395844 |

## Normative detail categories recorded separately

Conditions, exceptions, effects, delegations, periods, amounts,
rounding and enforcement dates are recorded in independent fields
(data/DIRECTIVE_AXES.json), never merged into one generic blob.

- conditions: 852 units
- exceptions: 168 units
- effects: 316 units
- delegations: 145 units
- periods: 115 units
- amounts: 298 units
- rounding: 27 units
- enforcement_dates: 15 units

## Reading this ledger

A unit reaching the old `FULLY_VERIFIED` headline is recorded here with all eight technical axes achieved, but it may still be a `COMPUTABLE_SLICE_ONLY` model of a single clause. That is NOT a whole-article or whole-law claim.

Human legal review is a distinct axis. Technical proof, kernel attestation and mechanical source re-extraction cannot advance it; only a recorded human decision can.

Detailed per-unit rows (law id, revision, article, coordinates, scope kind and all nine states) are in `data/DIRECTIVE_AXES.json`.
