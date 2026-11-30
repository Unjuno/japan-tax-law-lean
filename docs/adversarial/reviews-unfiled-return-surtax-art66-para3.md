# Adversarial review — 国税通則法 第六十六条第三項 / UnfiledReturnSurtaxArt66Para3

### UnfiledReturnSurtaxArt66Para3.lean

Norm unit: `NORM|4d079f4f8f01db3312c78e81e458245b272c0c68499a3ea4040bab2a4c2eb644`
Method: 独立再抽出 (independent re-extraction) from the pinned bytes, separate
from the implementation/spec authoring path. 一次資料 照合 判定 recorded below
in H/T/D/C/U form. This is a technical adversarial review, NOT a human legal
determination.

## H — falsifiable hypotheses

1. The three slices do not partition the tax base (a yen is double-counted or dropped).
2. The 5-point reduction applies to only one bracket, not all three.
3. The 三百万円 applicability threshold is inclusive (≥) rather than exclusive (>).
4. The subtraction order is reversed (累積納付税額 part minus adjusted part).
5. The kanji numerals 五十万 / 三百万 are mis-transcribed as 50,000 / 300,000.
6. The spec is circular — it reuses implementation constants/definitions.

## T — reproduction tests

1. `example := slices_partition x` for x ∈ {0, 499999, 500000, 500001, 2999999, 3000000, 3000001, 10000000} plus the universal theorem proved by `omega`.
2. `rates_drop_five`: `rate_i r + (if r then 5 else 0) = {15,20,30}` for both `r`.
3. `applies 3000000 = false`, `applies 3000001 = true`.
4. `surtax 4000000 1000000 false = 700000` — reversed order would give a different number.
5. `spec_caps_verified`: `specFirstCap = 500000 ∧ specSecondCap = 3000000`, both rebuilt from kanji.
6. Spec defines its own `specSlice`, `specRate`, `specWeighted`, `specSurtax` with no impl identifier; only `agrees_slice*`, `agrees_rate*`, `agrees_weighted`, `agrees_surtax` bridge them.

## D — decisions

1. REFUTED — `slices_partition` is a universal kernel-checked theorem; boundary examples pass.
2. REFUTED — 原文 says 「その割合から百分の五の割合を減じた割合。以下この項において同じ。」; all three items use that rate. `agrees_rate0/1/2` confirm all three reduce.
3. REFUTED — 原文 says 「三百万円を超えるとき」; `applies` uses strict `<`.
4. REFUTED — 原文 says 「加算後累積納付税額を…合計額から累積納付税額を…合計額を控除した金額」; impl subtracts weighted(paid) from weighted(adjusted).
5. REFUTED — pinned needles 「五十万円」「三百万円」 and `spec_caps_verified` (5×10×10^4, 3×100×10^4).
6. REFUTED — spec has no implementation identifier in any `spec*` definition; agreement is a theorem, not a definition.

## C — competing interpretations

- The parenthetical deduction for facts not attributable to the taxpayer might be read as outside the 第三項 operator; here it is caller-established inside `adjustedCumulative`. Recorded, not resolved by automation.
- Integer-yen truncation of `amount × percentage / 100` at one-yen inputs is a statutory-neutral modelling choice; an alternative ceiling rule would change boundary values. Recorded, not silently assumed.

## U — uncertainty

- The cabinet-order formula for the deduction and the paragraph 1/9 applicability tests are not modelled; they remain caller-established.
- No human legal review has been recorded (`LEGAL_REVIEW_PENDING`). This review establishes technical correspondence only.
