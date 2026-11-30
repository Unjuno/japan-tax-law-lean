import JapanTaxLaw.LocalTax599SevenInclusiveSpec

/- Kernel-decided boundary checks for 「七月一日前一年以内に基準面積以上の土地を取得」. -/
namespace JapanTaxLaw.LocalTax599SevenInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 6 = false := by decide  -- threshold_below
example : inScopeBool 7 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 8 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 7 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 6 := by unfold inScope; decide  -- outside (Prop)
example : inScope 7 ↔ specInScope 7 := agree_scope 7
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax599SevenInclusive
