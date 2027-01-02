# Coordinator state (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/coordinator.py`.

Loop: INSPECT -> SELECT -> CLAIM -> FORMALIZE -> PROVE -> CHALLENGE -> VERIFY -> INTEGRATE -> REPEAT

- queue units: 396854
- statuses: BLOCKED=2, FULLY_VERIFIED=1026, NOT_STARTED=395818, PROVED_SCOPE=8
- selected this iteration: 12
- blocked by dependency/blocker: 231 (reported, not stopping the queue)
- human legal review: LEGAL_REVIEW_PENDING, separate axis; never a filter or a formalization gate

| role | assigned unit ids |
|---|---|
| FORMALIZE | NORM|017e72f31783162efc1, NORM|8963ffdf6084ef6bd3c, NORM|976a27a3c8b80bd6a52, NORM|1fd81f075a6f5075b19, NORM|b804138c07d771c36e1 |
| PROVE | — |
| CHALLENGE | NORM|34bd66166b34b6d6ba9, NORM|1be7d7e200882d1e5b3, NORM|15884c004dd21457b44, NORM|bb0c259ec1884d94561 |
| VERIFY | NORM|2da7e4fb2bc943689c2, NORM|fe2d863b549f87eb767, NORM|e793442266061792ae2 |

Role separation: the formalizer writes spec + implementation, the prover writes kernel bridges/tests, and the challenger writes an independent module-specific H/T/D/C/U review. One unit is assigned to one role at a time; claims prevent parallel edits of the same artifact.

Machine-readable assignment packets: `build/coordinator_assignments.json`.
