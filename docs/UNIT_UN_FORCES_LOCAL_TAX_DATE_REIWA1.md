# Unit review — 国連軍地位協定地方税法特例法 附則第一条（令和元年十月一日施行）

Normative unit id: `NORM|4303a6182f29bd933ffe0e2e380d797092080be2e5ae9b041074114820723301`

Law: 329AC0000000188, Act, revision `329AC0000000188_20260401_508AC0000000002`,
snapshot `data/raw/329AC0000000188_20260401_508AC0000000002.law.json`, sha256
`0b656810c359c5f15abac674f5dce950efb361000335fcc70ae8926b9ef71361`.

Verbatim source text: 「この法律は、令和元年十月一日から施行する。」 (verbatim-unique).
Kind: **REFERENCE** — enforcement date fixed by a supplementary provision (附則).
This is a distinct date norm from the already-modelled 昭和三十五年七月一日 provision.

## Source correspondence (independent of Lean)

| field | value |
|---|---|
| H | This provision fixes the enforcement date at Reiwa 1, October 1. |
| T | Durable pin `data/TRANSCRIPTION_PINS/UnForcesLocalTaxEnforcementDateReiwa1.json`: law 329AC0000000188, 附則 第一条, verbatim needle unique. `spec_literals = {10}` verified (十 = 10; 一 structural). |
| D | PASS — needle unique in scoped 附則; date triple (1, 10, 1). |
| C | A different month or day is rejected by kernel-decided examples. |
| U | Transcription fidelity only; Gregorian conversion and other supplementary articles need human legal review (`LEGAL_REVIEW_PENDING`). |

## Model and proof scope

- Impl: `enforcementEraYear=1`, `enforcementMonth=10`, `enforcementDay=1`; triple equality.
- Independent spec: successor-shifted equality; universal `agree_enforcement_date` by definitional rfl, axiom-free.
- Tests: 7 kernel-decided examples; 4 boundary categories.

## Not modelled

Gregorian conversion and other supplementary articles. Computable slice of one
REFERENCE norm in the 附則 layer.

## Adversarial review

See `docs/adversarial/reviews-un-forces-local-tax-date-reiwa1.md` (H/T/D/C/U).
No legal correctness claimed; human legal review pending.

## Integration verification
- Final gate verification: all regeneration gates pass locally (sweep_gate -> l7 --write -> coverage --write order). Human legal review pending.
