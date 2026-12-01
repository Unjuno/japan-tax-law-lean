# Unit review — 第三条第二項（令和五年分・選択記載要件）

Normative unit id: `NORM|17614fe65e0bd64b4e8b6eb8755b958aa45de6b4aa53b38d7a2a6005b807cc26`

Law: 506AC0000000001, Act, revision `506AC0000000001_20240221_000000000000000`,
snapshot `data/raw/506AC0000000001_20240221_000000000000000.law.json`, sha256
`ca026cd79404da9c243454e1aaac46352123ee797afb673654386fd765fabe18`.

Verbatim source text: 「前項の規定は、令和五年分の確定申告書、修正申告書又は更正請求書に同項の規定の適用を受けようとする旨の記載がある場合に限り、適用する。」 (verbatim-unique in whole law).
Kind: **CONDITION** — the previous paragraph applies only to Reiwa-5 returns that contain the election statement.

## Source correspondence (independent of Lean)

| field | value |
|---|---|
| H | The gate is `year = 5 AND election statement present`; a Reiwa-4/6 return or a return without the statement is excluded. |
| T | Durable pin `data/TRANSCRIPTION_PINS/Reiwa5ElectionCondition.json`; independent re-extraction recomputes SHA-256 from the raw snapshot; needle exact-unique. `spec_literals={5}` verified against 原文 (五 = 五). |
| D | PASS — boundaries at 4/5/6 and both election values decided in the kernel. |
| C | A reading that lets year 4/6 or a non-electing return through is rejected by kernel-decided examples. |
| U | Transcription fidelity only; the substantive rule of 前項, the three return kinds and other paragraphs need human legal review (`LEGAL_REVIEW_PENDING`). |

## Model and proof scope

- Impl: `eligibleYear = 5`; `applies year elected := decide (year == eligibleYear) && elected`.
- Independent spec: own `specYear = 5` with a successor-shifted comparison; universal `agree_election_condition` proved by definitional equality, axiom-free.
- Tests: 9 kernel-decided examples; 5 boundary categories.

## Not modelled

Substantive rule of 前項, enumeration of the three return kinds (caller-established), and other paragraphs. Computable slice of one CONDITION norm.

## Adversarial review

See `docs/adversarial/reviews-reiwa5-election-condition.md` (H/T/D/C/U).
No legal correctness claimed; human legal review pending.
