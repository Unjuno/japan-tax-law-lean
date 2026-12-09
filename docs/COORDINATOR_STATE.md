# Coordinator state (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/coordinator.py`.

Loop: INSPECT -> SELECT -> CLAIM -> FORMALIZE -> PROVE -> CHALLENGE -> VERIFY -> INTEGRATE -> REPEAT

- queue units: 396854
- statuses: BLOCKED=2, FULLY_VERIFIED=1441, NOT_STARTED=395378, PROVED_SCOPE=33
- selected this iteration: 12
- blocked by dependency/blocker: 181 (reported, not stopping the queue)
- human legal review: LEGAL_REVIEW_PENDING, separate axis; never a filter or a formalization gate

| role | assigned unit ids |
|---|---|
| FORMALIZE | NORM|fe2d863b549f87eb767, NORM|a11280c637a5ae6f1fc, NORM|e793442266061792ae2, NORM|0c5bbb344cb4d605c41, NORM|8fe27993461f995a934 (+4) |
| PROVE | — |
| CHALLENGE | NORM|857ab8c306d7ae9ad2e, NORM|35a13101d938c5a9c05, NORM|34a573f53421262fb93 |
| VERIFY | — |

Role separation: the formalizer writes spec + implementation, the prover writes kernel bridges/tests, and the challenger writes an independent module-specific H/T/D/C/U review. One unit is assigned to one role at a time; claims prevent parallel edits of the same artifact.

Machine-readable assignment packets: `build/coordinator_assignments.json`.
