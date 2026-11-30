# Unit review — 第一条第三項（原産地の委任先）

Normative unit id: `NORM|99720d5a635a331809eab5f61fdd9ded7e34eaec176c9a498a331cd11c709173`

Law: 429CO0000000324, 政令, revision `429CO0000000324_20180331_430CO0000000121`,
snapshot `data/raw/429CO0000000324_20180331_430CO0000000121.law.json`, sha256
`6c7bc7c349795ae73875b2f6b5cdf1eff0f9aba8aaa9aa650d8b2a63c7dcd3db`.

Verbatim source text: 「この政令における原産地については、関税法施行令（昭和二十九年政令第百五十号）第四条の二第四項に定めるところによる。」 (verbatim-unique in whole law).
Kind: **DELEGATION** — the definition of 原産地 is delegated to another ordinance.

## Source correspondence (independent of Lean)

| field | value |
|---|---|
| H | The delegation target is exactly 昭和29年政令150号 第四条の二 第四項, i.e. the ordinal tuple (29,150,4,2,4). |
| T | Durable pin `data/TRANSCRIPTION_PINS/OriginDelegationTarget.json`; independent SHA-256 recomputation from raw snapshot; needle exact-unique. `spec_literals={2,4,29,150}` verified against 原文 kanji (二/四/二十九/百五十). |
| D | PASS — exact tuple accepted; each coordinate off-by-one rejected in the kernel. |
| C | A target with a different year, order number, article, sub-article or paragraph is outside the delegation. |
| U | Transcription fidelity only; substantive rules of the referenced ordinance need human legal review (`LEGAL_REVIEW_PENDING`). |

## Model and proof scope

- Impl: five transcribed constants and `isDelegationTarget` over the exact tuple.
- Independent spec: own successor-shifted constants; universal `agree_delegation_target` proved by definitional equality, axiom-free.
- Tests: 12 kernel-decided examples; 4 boundary categories.

## Not modelled

The substantive rules of the referenced ordinance. Computable slice of one DELEGATION norm — a cross-law reference relation.

## Adversarial review

See `docs/adversarial/reviews-origin-delegation-target.md` (H/T/D/C/U).
No legal correctness claimed; human legal review pending.
