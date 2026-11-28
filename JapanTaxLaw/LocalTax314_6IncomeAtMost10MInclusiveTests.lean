import JapanTaxLaw.LocalTax314_6IncomeAtMost10MInclusiveSpec

/- Kernel-decided boundary checks for 「（ｉ）　（ｉｉ）に掲げる場合以外の場合　五万円（当該納税義務者の前年の合計所得金額が九百万円を超え九百五十万円以下である場合には四万円、当該納税義務者の前年の合計所得金額が九百五十万円を超え千万円以下である場合には二万円）」. -/
namespace JapanTaxLaw.LocalTax314_6IncomeAtMost10MInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 9_999_999 = true := by decide  -- threshold_below
example : inScopeBool 10_000_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 10_000_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 10_000_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 10_000_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 10_000_000 ↔ specInScope 10_000_000 := agree_scope 10_000_000
example (income : Nat) : inScope income ↔ specInScope income := agree_scope income

end JapanTaxLaw.LocalTax314_6IncomeAtMost10MInclusive
