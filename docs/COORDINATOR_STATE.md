# Coordinator state (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/coordinator.py`.

Loop: INSPECT -> SELECT -> CLAIM -> FORMALIZE -> PROVE -> CHALLENGE -> VERIFY -> INTEGRATE -> REPEAT

- queue units: 396854
- statuses: BLOCKED=2, FULLY_VERIFIED=1022, NOT_STARTED=395822, PROVED_SCOPE=8
- selected this iteration: 12
- blocked by dependency/blocker: 229 (reported, not stopping the queue)
- human legal review: LEGAL_REVIEW_PENDING, separate axis; never a filter or a formalization gate

| role | assigned unit ids |
|---|---|
| FORMALIZE | NORM|0247806d0427fe7583a, NORM|0b71447dd03ccf59012, NORM|017e72f31783162efc1, NORM|8963ffdf6084ef6bd3c, NORM|209041f44c26ba298c4 |
| PROVE | — |
| CHALLENGE | NORM|34bd66166b34b6d6ba9, NORM|1be7d7e200882d1e5b3, NORM|15884c004dd21457b44, NORM|bb0c259ec1884d94561 |
| VERIFY | NORM|2da7e4fb2bc943689c2, NORM|fe2d863b549f87eb767, NORM|e793442266061792ae2 |

Role separation: the formalizer writes spec + implementation, the prover writes kernel bridges/tests, and the challenger writes an independent module-specific H/T/D/C/U review. One unit is assigned to one role at a time; claims prevent parallel edits of the same artifact.

Machine-readable assignment packets: `build/coordinator_assignments.json`.
