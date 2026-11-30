import JapanTaxLaw.LocalTax314_7GiftReturnThirtyPercentInclusiveSpec

/- Kernel-decided boundary checks for 「三十に相当する金額以下であること」. -/
namespace JapanTaxLaw.LocalTax314_7GiftReturnThirtyPercentInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 29 = true := by decide  -- threshold_below
example : inScopeBool 30 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 31 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 30 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 31 := by unfold inScope; decide  -- outside (Prop)
example : inScope 30 ↔ specInScope 30 := agree_scope 30
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax314_7GiftReturnThirtyPercentInclusive
