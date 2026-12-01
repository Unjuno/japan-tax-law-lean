# Unit review — 第十四条第三項（読替え参照範囲）

Normative unit id: `NORM|4d997a309015a001a873a8e6799972db1d18624d6538a2364526cbdab6cb05b6`

Law: 420CO0000000164, 政令 (所得税法等の一部を改正する法律附則第百十九条の二の規定による経過措置を定める政令), revision `420CO0000000164_20090401_421CO0000000107`,
snapshot `data/raw/420CO0000000164_20090401_421CO0000000107.law.json`, sha256
`f151fa2897b78abea4318281271a53637b198c0549e24abcbaae6b7c4508baba`.

Verbatim source text: 「同法第十三条第五項において準用する関税定率法（明治四十三年法律第五十四号）第十五条第二項、第十六条第二項又は第十七条第四項」 (verbatim-unique in whole law).
Kind: **READING** — a cross-reference target set for a 準用/読替え via 第十三条第五項.

## Source correspondence (independent of Lean)

| field | value |
|---|---|
| H | The reading selects exactly 関税定率法 (明治43年法律54号) provisions (15,2), (16,2), (17,4); other article/paragraph pairs are outside the scope. |
| T | Durable pin `data/TRANSCRIPTION_PINS/TariffRateReadingScope.json`; independent SHA-256 recomputation from raw snapshot; needle exact-unique. `spec_literals={2,4,5,13,15,16,17,43,54}` verified against 原文 kanji. |
| D | PASS — each in-scope pair and its near-miss neighbors (15,3), (16,1), (17,2), (18,4) decided in the kernel. |
| C | Adding any other paragraph to articles 15/16/17, or article 18, is rejected. |
| U | Transcription fidelity only; the substantive effects of the cited provisions and the surrounding table need human legal review (`LEGAL_REVIEW_PENDING`). |

## Model and proof scope

- Impl: metadata constants (13, 5, 43, 54) and `inReadingScope art para` over the three enumerated pairs.
- Independent spec: own successor-shifted constants and comparisons; universal `agree_reading_scope` proved by definitional equality, axiom-free.
- Tests: 12 kernel-decided examples; 4 boundary categories.

## Not modelled

The substantive rules of the cited provisions and the surrounding table. Computable slice of one READING norm.

## Adversarial review

See `docs/adversarial/reviews-tariff-rate-reading-scope.md` (H/T/D/C/U).
No legal correctness claimed; human legal review pending.
