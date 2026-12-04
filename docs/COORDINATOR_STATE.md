# Coordinator state (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/coordinator.py`.

Single-agent loop (sequential evidence stages): INSPECT -> SELECT -> CLAIM -> FORMALIZE -> PROVE -> CHALLENGE -> VERIFY -> INTEGRATE -> REPEAT

- queue units: 396854
- statuses: BLOCKED=2, FULLY_VERIFIED=1418, NOT_STARTED=395434
- selected this iteration: 12
- blocked by dependency/blocker: 181 (reported, not stopping the queue)
- human legal review: LEGAL_REVIEW_PENDING, separate axis; never a filter or a formalization gate

| next evidence stage | selected unit ids |
|---|---|
| FORMALIZE | NORM|4d079f4f8f01db3312c, NORM|2da7e4fb2bc943689c2, NORM|fe2d863b549f87eb767, NORM|35a13101d938c5a9c05, NORM|a11280c637a5ae6f1fc (+7) |
| PROVE | — |
| CHALLENGE | — |
| VERIFY | — |

Evidence stages: formalize writes spec + implementation, prove writes kernel bridges/tests, challenge records an independent module-specific H/T/D/C/U review, and verify confirms reproducible evidence. One agent performs these stages sequentially; an agent's own review is not independent. The existing assignment table records only the next stage for each unit.

Machine-readable iteration packet: `build/coordinator_assignments.json`.
