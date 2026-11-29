import JapanTaxLaw.LocalTax314_2NineMillionInclusiveSpec

/- Kernel-decided boundary checks for 「計所得金額が九百万円以下である場合」. -/
namespace JapanTaxLaw.LocalTax314_2NineMillionInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 8_999_999 = true := by decide  -- threshold_below
example : inScopeBool 9_000_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 9_000_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 9_000_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 9_000_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 9_000_000 ↔ specInScope 9_000_000 := agree_scope 9_000_000
example (income : Nat) : inScope income ↔ specInScope income := agree_scope income

end JapanTaxLaw.LocalTax314_2NineMillionInclusive
