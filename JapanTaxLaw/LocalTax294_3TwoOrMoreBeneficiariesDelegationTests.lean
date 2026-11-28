import JapanTaxLaw.LocalTax294_3TwoOrMoreBeneficiariesDelegationSpec

/- Kernel-decided boundary checks for 「受益者が二以上ある場合における第一項の規定の適用、前項」. -/
namespace JapanTaxLaw.LocalTax294_3TwoOrMoreBeneficiariesDelegation

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 1 = false := by decide  -- threshold_below
example : inScopeBool 2 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 3 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 2 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 1 := by unfold inScope; decide  -- outside (Prop)
example : inScope 2 ↔ specInScope 2 := agree_scope 2
example (beneficiaries : Nat) : inScope beneficiaries ↔ specInScope beneficiaries := agree_scope beneficiaries

end JapanTaxLaw.LocalTax294_3TwoOrMoreBeneficiariesDelegation
