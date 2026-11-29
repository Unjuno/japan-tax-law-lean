import JapanTaxLaw.TaxFinance

/-
# CarbonContentCeiling — 不当廉売関税政令 art.1 第一号（炭素含有量 0.25% 未満）

Pinned: law 504CO0000000372, revision 504CO0000000372_20221208_000000000000000,
raw `data/raw/504CO0000000372_20221208_000000000000000.law.json`, Article 1.

原文逐語: 「炭素の含有量が全重量の〇・二五パーセント未満のもの」

Variable: `scaled : Nat` = 炭素重量 / 全重量 × 10^4 (unit 1/10^4; 0.25% → 25).
`belowCarbonCeiling scaled := scaled < 25` (STRICT: 未満).

Scope: ONLY the numeric ceiling. Other conditions of item 1, certification,
origin period and the duty rate are NOT MODELLED. No `sorry`, `admit`,
`axiom`, no `Classical.choice`.
-/
namespace JapanTaxLaw.CarbonContentCeiling

def ceilingScaled : Nat := 25

@[reducible] def belowCarbonCeiling (scaled : Nat) : Prop :=
  scaled < ceilingScaled

example : belowCarbonCeiling 24 := by decide
example : ¬ belowCarbonCeiling 25 := by decide
example : belowCarbonCeiling 0 := by decide

end JapanTaxLaw.CarbonContentCeiling
