import JapanTaxLaw.InheritanceTax66_2FiveInclusiveSpec

/- Kernel-decided boundary checks for 「ロ被相続人の相続の開始前五年以内において当該被相続人に係」. -/
namespace JapanTaxLaw.InheritanceTax66_2FiveInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 4 = true := by decide  -- threshold_below
example : inScopeBool 5 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 6 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 5 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 6 := by unfold inScope; decide  -- outside (Prop)
example : inScope 5 ↔ specInScope 5 := agree_scope 5
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.InheritanceTax66_2FiveInclusive
