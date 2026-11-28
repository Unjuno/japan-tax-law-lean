import JapanTaxLaw.LocalTax701_19OneMillionFiveHundredThousandInclusiveSpec

/- Kernel-decided boundary checks for 「以下の拘禁刑若しくは百五十万円以下の罰金に処し」. -/
namespace JapanTaxLaw.LocalTax701_19OneMillionFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 1_499_999 = true := by decide  -- threshold_below
example : inScopeBool 1_500_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 1_500_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 1_500_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 1_500_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 1_500_000 ↔ specInScope 1_500_000 := agree_scope 1_500_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax701_19OneMillionFiveHundredThousandInclusive
