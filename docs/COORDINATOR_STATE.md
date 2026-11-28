# Coordinator state (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/coordinator.py`.

Loop: INSPECT -> SELECT -> FORMALIZE -> PROVE -> CHALLENGE -> VERIFY -> COMMIT -> REPEAT

- queue units: 396854
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
- statuses: BLOCKED=2, FULLY_VERIFIED=1281, NOT_STARTED=395571
=======
- statuses: BLOCKED=2, FULLY_VERIFIED=1256, NOT_STARTED=395596
>>>>>>> d16ea7695 (Verify customs tariff art.17 reexport-goods delegation (DELEGATION NORM|7683650c))
=======
- statuses: BLOCKED=2, FULLY_VERIFIED=1256, NOT_STARTED=395596
>>>>>>> 14e57e31d (Verify inheritance tax art.32 equivalent-cause delegation (DELEGATION NORM|82d24538))
=======
- statuses: BLOCKED=2, FULLY_VERIFIED=1282, NOT_STARTED=395570
>>>>>>> 09e628d20 (Verify customs tariff art.15 exhibition-goods scope exception (EXCEPTION NORM|b8c68108))
- selected this iteration: 12
- blocked by dependency/blocker: 134 (reported, not stopping the queue)
- human legal review: LEGAL_REVIEW_PENDING, separate axis; never a filter or a formalization gate

| role | assigned unit ids |
|---|---|
| FORMALIZE | NORM|04b6d44ade06008d19d, NORM|e78f6d9b6656ad2f410, NORM|3c03970b97325aebc96, NORM|3f2a8da12d2428d8dec, NORM|4d079f4f8f01db3312c (+7) |
| PROVE | — |
| CHALLENGE | — |
| VERIFY | — |

Role separation: the formalizer writes spec + implementation, the prover writes kernel bridges/tests, and the challenger writes an independent module-specific H/T/D/C/U review. One unit is assigned to one role at a time; claims prevent parallel edits of the same artifact.

Machine-readable assignment packets: `build/coordinator_assignments.json`.
