import JapanTaxLaw.InheritanceTax19SevenInclusiveSpec

/- Kernel-decided boundary checks for 「七年以内に当該相続に」. -/
namespace JapanTaxLaw.InheritanceTax19SevenInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 6 = true := by decide  -- threshold_below
example : inScopeBool 7 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 8 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 7 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 8 := by unfold inScope; decide  -- outside (Prop)
example : inScope 7 ↔ specInScope 7 := agree_scope 7
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.InheritanceTax19SevenInclusive
