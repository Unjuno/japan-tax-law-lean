# Unit review — 関税等不服審査会令 第五条（関税・知的財産分科会の設置）

Normative unit id: `NORM|2275122ead484dd730f7ac8f3d999a090a2f30986d9bde70050439c6e998f44c`

Law: 412CO0000000277 (関税等不服審査会令), Cabinet Order, revision
`412CO0000000277_20160401_428CO0000000168`, snapshot
`data/raw/412CO0000000277_20160401_428CO0000000168.law.json`, sha256
`c473d24ee2e16ec16f15f5ff52b870890a6ae70648672b3a47c0c26f75cc7709`.

Verbatim source text: 「審査会に、関税・知的財産分科会（以下「分科会」という。）を置く。」 — verbatim-unique in the whole pinned ordinance.

Kind: **CONDITION / structural establishment** — the article establishes one
subcommittee and introduces its statutory abbreviation.

## Source correspondence (independent of Lean)

| field | value |
|---|---|
| H | 第五条は審査会に関税・知的財産分科会を置き、その呼称を「分科会」と定める。 |
| T | Durable pin `data/TRANSCRIPTION_PINS/CustomsBoardIPSubcommittee.json`: law 412CO0000000277, 第五条, needle verbatim-unique. Re-runnable `python scripts/ci/transcription_audit.py`. |
| D | PASS — needle unique in the pinned ordinance; full name and abbreviation transcribed exactly; universal kernel-checked agreement between impl and independent spec. |
| C | 「置く」 is read as a structural establishment norm (existence of the named subcommittee), not as a mandate about its composition or procedure. Alternative reading (implicit quorum/jurisdiction) recorded, not adopted. |
| U | Composition, jurisdiction, quorum and procedure are separate norms not modelled here. Human legal review pending. |

## Model and proof scope

- Impl: `fullName`, `shortName`, `establishedIndex`, `isSubcommittee`, `indicator`.
- Independent spec: full name built from four kanji components, index as `1 - 1`, successor-shifted equality; universal `agree_*` bridges, axiom-free.
- `lake build JapanTaxLaw.CustomsBoardIPSubcommitteeTests`: 5/5 jobs green.
- Boundary examples: index 0 (established), 1 and 2 (not established), 0/1 indicator.

## Not modelled

Composition, jurisdiction, quorum, and procedure of the subcommittee. Scope:
`COMPUTABLE_SLICE_ONLY` of one CONDITION norm.

## Adversarial review

See `docs/adversarial/reviews-customs-board-ip-subcommittee.md` (H/T/D/C/U).
No legal correctness claimed; human legal review pending.
