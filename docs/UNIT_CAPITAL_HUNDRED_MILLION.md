# Unit review — 第五条（資本金一億円超の法人）

Normative unit id: `NORM|6a32cc38f4199ea1381c65580926a425fa5e0a8fef86225517e64d4347a89230`

Law: 507M60000040031, 省令, revision `507M60000040031_20260414_508M60000040042`,
snapshot `data/raw/507M60000040031_20260414_508M60000040042.law.json`, sha256
`a212171b4c3150bff23bd04f2f8b84f9de9253257d0528bdb1ece51116f05f82`.

Verbatim source text: 「その設立の時における資本金の額又は出資金の額が一億円を超える法人（公益法人等（法人税法第二条第六号に規定する公益法人等をいう。次号及び第三号において同じ。）を除く。）」 (verbatim-unique in whole law).
Kind: **EXCEPTION** — a strict capital threshold with a public-interest exclusion.

## Source correspondence (independent of Lean)

| field | value |
|---|---|
| H |Qualification requires `capital > 100,000,000` 円 and not being a 公益法人等; exactly 100,000,000 is excluded (strict 「超える」). |
| T | Durable pin `data/TRANSCRIPTION_PINS/CapitalHundredMillionThreshold.json`; independent SHA-256 recomputation from raw snapshot; needle exact-unique. `spec_literals={100000000}` verified against 原文 (一億円). |
| D | PASS — boundaries at 99,999,999 / 100,000,000 / 100,000,001 plus the exclusion flag decided in the kernel. |
| C | A reading that includes exactly 100,000,000 or a 公益法人等 is rejected by kernel-decided examples. |
| U | Transcription fidelity only; the definition of 公益法人等 and the substantive special tax computation need human legal review (`LEGAL_REVIEW_PENDING`). |

## Model and proof scope

- Impl: `capitalThreshold = 100_000_000`; `exceedsThreshold capital publicInterest := decide (threshold < capital) && !publicInterest`.
- Independent spec: own threshold constant with a successor-shifted `<=` formula; universal `agree_capital_threshold` proved by definitional equality, axiom-free.
- Tests: 8 kernel-decided examples; 4 boundary categories.

## Not modelled

Other items of 第五条 and the substantive special tax computation. Computable slice of one EXCEPTION norm with a real numeric threshold.

## Adversarial review

See `docs/adversarial/reviews-capital-hundred-million.md` (H/T/D/C/U).
No legal correctness claimed; human legal review pending.
