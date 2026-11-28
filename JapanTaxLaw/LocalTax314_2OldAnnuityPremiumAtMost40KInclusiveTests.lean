import JapanTaxLaw.LocalTax314_2OldAnnuityPremiumAtMost40KInclusiveSpec

/- Kernel-decided boundary checks for 「を超え四万円以下である場合」. -/
namespace JapanTaxLaw.LocalTax314_2OldAnnuityPremiumAtMost40KInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 39_999 = true := by decide  -- threshold_below
example : inScopeBool 40_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 40_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 40_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 40_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 40_000 ↔ specInScope 40_000 := agree_scope 40_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax314_2OldAnnuityPremiumAtMost40KInclusive
