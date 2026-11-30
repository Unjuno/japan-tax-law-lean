import JapanTaxLaw.InheritanceTax19_2TwoInclusiveSpec

/- Kernel-decided boundary checks for 「額をもつてその納付すべき相続税額とし、第一号に掲げる金額が第二号に掲げる金額以下であるときは、その納付すべき相続税額は、ないものとする。一当」. -/
namespace JapanTaxLaw.InheritanceTax19_2TwoInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 1 = true := by decide  -- threshold_below
example : inScopeBool 2 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 3 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 2 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 3 := by unfold inScope; decide  -- outside (Prop)
example : inScope 2 ↔ specInScope 2 := agree_scope 2
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.InheritanceTax19_2TwoInclusive
