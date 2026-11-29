import JapanTaxLaw.LocalTax154ThreeStrictSpec

/- Kernel-decided boundary checks for 「総排気量が三リットルを超え」. -/
namespace JapanTaxLaw.LocalTax154ThreeStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 2 = false := by decide  -- threshold_below
example : inScopeBool 3 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 4 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 3 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 4 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 4 ↔ specInScope 4 := agree_scope 4
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax154ThreeStrict
