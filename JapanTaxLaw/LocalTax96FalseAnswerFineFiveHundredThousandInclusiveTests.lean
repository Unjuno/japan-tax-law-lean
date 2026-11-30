import JapanTaxLaw.LocalTax96FalseAnswerFineFiveHundredThousandInclusiveSpec

/- Kernel-decided boundary checks for 「五十万円以下の罰金に処する。一第九十四条第六項の場合において、国税徴収法第百四十一条の」. -/
namespace JapanTaxLaw.LocalTax96FalseAnswerFineFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 499_999 = true := by decide  -- threshold_below
example : inScopeBool 500_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 500_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 500_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 500_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 500_000 ↔ specInScope 500_000 := agree_scope 500_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax96FalseAnswerFineFiveHundredThousandInclusive
