# Coordinator state (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/coordinator.py`.

Loop: INSPECT -> SELECT -> FORMALIZE -> PROVE -> CHALLENGE -> VERIFY -> COMMIT -> REPEAT

- queue units: 396854
- statuses: BLOCKED=2, FULLY_VERIFIED=1380, NOT_STARTED=395472
- selected this iteration: 12
- blocked by dependency/blocker: 180 (reported, not stopping the queue)
- human legal review: LEGAL_REVIEW_PENDING, separate axis; never a filter or a formalization gate

| role | assigned unit ids |
|---|---|
| FORMALIZE | NORM|e78f6d9b6656ad2f410, NORM|3c03970b97325aebc96, NORM|3f2a8da12d2428d8dec, NORM|2da7e4fb2bc943689c2, NORM|fe2d863b549f87eb767 (+7) |
| PROVE | — |
| CHALLENGE | — |
| VERIFY | — |

Role separation: the formalizer writes spec + implementation, the prover writes kernel bridges/tests, and the challenger writes an independent module-specific H/T/D/C/U review. One unit is assigned to one role at a time; claims prevent parallel edits of the same artifact.

Machine-readable assignment packets: `build/coordinator_assignments.json`.
