# Coordinator state (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/coordinator.py`.

Loop: INSPECT -> SELECT -> CLAIM -> FORMALIZE -> PROVE -> CHALLENGE -> VERIFY -> INTEGRATE -> REPEAT

- queue units: 396854
- statuses: BLOCKED=2, FULLY_VERIFIED=1004, NOT_STARTED=395835, PARTIAL=9, PROVED_SCOPE=4
- selected this iteration: 1
- blocked by dependency/blocker: 52 (reported, not stopping the queue)
- human legal review: LEGAL_REVIEW_PENDING, separate axis; never a filter or a formalization gate

| role | assigned unit ids |
|---|---|
| FORMALIZE | — |
| PROVE | — |
| CHALLENGE | — |
| VERIFY | NORM|2da7e4fb2bc943689c2 |

Role separation: the formalizer writes spec + implementation, the prover writes kernel bridges/tests, and the challenger writes an independent module-specific H/T/D/C/U review. One unit is assigned to one role at a time; claims prevent parallel edits of the same artifact.

Machine-readable assignment packets: `build/coordinator_assignments.json`.
