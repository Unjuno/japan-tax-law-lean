# Coordinator state (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/coordinator.py`.

Loop: INSPECT -> SELECT -> CLAIM -> FORMALIZE -> PROVE -> CHALLENGE -> VERIFY -> INTEGRATE -> REPEAT

- queue units: 396854
- statuses: BLOCKED=2, FULLY_VERIFIED=625, NOT_STARTED=396227
- selected this iteration: 12
- blocked by dependency/blocker: 52 (reported, not stopping the queue)
- human legal review: LEGAL_REVIEW_PENDING, separate axis; never a filter or a formalization gate

| role | assigned unit ids |
|---|---|
| FORMALIZE | NORM|91349ec2d835e0fe4fd, NORM|c3dacd3db5c9f63fae7, NORM|1db69bb3bef2d77f925, NORM|02d0463a61ade7ffe89, NORM|48c2cbcd5b000f32de8 (+7) |
| PROVE | — |
| CHALLENGE | — |
| VERIFY | — |

Role separation: the formalizer writes spec + implementation, the prover writes kernel bridges/tests, and the challenger writes an independent module-specific H/T/D/C/U review. One unit is assigned to one role at a time; claims prevent parallel edits of the same artifact.

Machine-readable assignment packets: `build/coordinator_assignments.json`.
