# Unit review — 附則第一条ただし書（昭和59年9月1日施行、条番号範囲）

Normative unit id: `NORM|bed9b3b91b41838c27c05ce72407b844534db444a8af3b870cbf57297dbaa5b0`

Law: 329CO0000000128, 政令 (Cabinet Order), revision
`329CO0000000128_20190107_430CO0000000161`, snapshot
`data/raw/329CO0000000128_20190107_430CO0000000161.law.json`, sha256
`e2b739a86758fd1ccdf824c37be7de5557ee9831dbe7486c37872d21fb53f95d`.

Verbatim source text: 「ただし、第二条、第四条から第十三条まで及び第二十条の改正規定並びに附則第四条から第九条までの規定は、昭和五十九年九月一日から施行する。」 (verbatim-unique in whole law).
Kind: **EXCEPTION** — an early-enforcement exception enumerating article ranges plus a fixed date.

## Source correspondence (independent of Lean)

| field | value |
|---|---|
| H | The exception applies only on 昭和59年9月1日 and only to 本則 2, 4–13, 20 and 附則 4–9; other articles/dates are outside the exception. |
| T | Durable pin `data/TRANSCRIPTION_PINS/Showa59EarlyEnforcementRanges.json`; independent re-extraction recomputes SHA-256 from the raw snapshot; needle exact-unique. `spec_literals={2,4,9,13,20,59}` verified against kanji (二/四/九/十三/二十/五十九). |
| D | PASS — all range boundaries decided in the kernel (2/3, 4/13/14, 20/21; 附則 4/9/10) and the exact date. |
| C | Reading 3, 14, 21 or 附則 10 into the exception is rejected; a wrong date is rejected. |
| U | Transcription fidelity only; Gregorian conversion and the general enforcement rule for the other provisions need human legal review (`LEGAL_REVIEW_PENDING`). |

## Model and proof scope

- Impl: `inMainScope n := decide (n==2 || (4<=n && n<=13) || n==20)`, `inSupplScope n := decide (4<=n && n<=9)`, `isEarlyDate y m d := decide (y==59 && m==9 && d==1)`, `appliesEarly := date && scope`.
- Independent spec: successor-shifted formulas for date and every range boundary; no impl identifier inside spec formulas.
- Universal `agree_early_enforcement` proved by definitional equality, kernel-checked axiom-free.
- Tests: 16 kernel-decided examples; 4 boundary categories.

## Not modelled

Gregorian conversion, the general enforcement rule for the remaining provisions, and other supplementary articles. Computable slice of one EXCEPTION norm in the 附則 layer.

## Adversarial review

See `docs/adversarial/reviews-showa59-early-enforcement-ranges.md` (H/T/D/C/U).
No legal correctness claimed; human legal review pending.
