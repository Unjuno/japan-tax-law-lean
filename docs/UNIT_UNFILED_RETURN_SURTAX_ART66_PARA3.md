# Unit review — 国税通則法 第六十六条第三項（無申告加算税・加算後累積納付税額三百万円超）

Normative unit id: `NORM|4d079f4f8f01db3312c78e81e458245b272c0c68499a3ea4040bab2a4c2eb644`

Law: 337AC0000000066 (国税通則法), Act, revision
`337AC0000000066_20261101_507AC0000000013`, snapshot
`data/raw/337AC0000000066_20261101_507AC0000000013.law.json`, sha256
`6f8b43e168652d228066cda3389a3bf6823900a9268e6bf97297cb6b25189dee`.

Verbatim source text (pinned, verbatim-unique first needle):
「加算後累積納付税額を次の各号に掲げる税額に区分してそれぞれの税額に当該各号に定める割合（…）を乗じて計算した金額の合計額から累積納付税額を当該各号に掲げる税額に区分してそれぞれの税額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。」

Kind: **EXCEPTION / computable rate operator** — paragraph 3 overrides paragraphs 1 and 2 once 加算後累積納付税額 exceeds 三百万円.

## Source correspondence (independent of Lean)

| field | value |
|---|---|
| H | 第三項は、加算後累積納付税額を三区分し、各号の割合を乗じた合計から累積納付税額の同様の合計を控除して無申告加算税額を算出する。割合は 15% / 20% / 30% で、調査予知なしの期限後申告・修正申告では各 5 ポイント減じる。適用は三百万円超。 |
| T | Durable pin `data/TRANSCRIPTION_PINS/UnfiledReturnSurtaxArt66Para3.json`: law 337AC0000000066, 第六十六条, 7 needles; re-runnable `python scripts/ci/transcription_audit.py`; `spec_literals = {500000, 3000000, 15, 20, 30, 5}` verified against 五十万 = 5×10×10^4, 三百万 = 3×100×10^4, 十五・二十・三十・五. |
| D | PASS — needle 1 verbatim-unique in the whole pinned law; all three bracket descriptions and all three percentages occur in the pinned 第六条的第三項. Slices partition the base exactly (`slices_partition`, kernel-checked for all Nat). |
| C | The 5-point reduction could be read as applying only to one bracket; the parenthetical says 「その割合」 (singular, each item's rate) followed by 「以下この項において同じ」, so it applies to all three. Alternative reading recorded, not adopted. |
| U | Transcription and arithmetic fidelity only. The cabinet-order deduction formula (政令で定めるところにより計算した金額), the paragraph 1 / paragraph 9 applicability tests, and rounding rules beyond the statute's integer-yen arithmetic are caller-established / not modelled. Human legal review pending. |

## Model and proof scope

- Impl: `slice1/slice2/slice3` via `min` and saturated subtraction; `rate1/2/3` with the 5-point reduction; `weighted`; `surtax`; strict `applies` threshold.
- Independent spec: boundaries are rebuilt from kanji numerals, slices are written as nested conditionals, percentages as `base − 5`, and multiplication order is reversed. The universal `agrees_surtax` bridge is axiom-free.
- Kernel checks: `lake build JapanTaxLaw.UnfiledReturnSurtaxArt66Para3Tests` — 5/5 jobs, no `sorry`/`admit`/`axiom`/`Classical.choice`.
- Boundary tests: 0, 499999, 500000, 500001, 2999999, 3000000, 3000001, 10000000; both rate modes; strict threshold; 100万円 cabinet-order deduction bringing a 400万円 base below the threshold.

## Not modelled

The cabinet-order formula for the deduction inside 加算後累積納付税額, the
paragraph 1 and paragraph 9 applicability determinations, and any
rounding convention beyond integer-yen truncation. Scope:
`COMPUTABLE_SLICE_ONLY` of one EXCEPTION norm.

## Adversarial review

See `docs/adversarial/reviews-unfiled-return-surtax-art66-para3.md` (H/T/D/C/U).
No legal correctness claimed; human legal review pending.

## Integration verification

No completion claimed while `NOT_STARTED > 0` and human legal reviews = 0.
