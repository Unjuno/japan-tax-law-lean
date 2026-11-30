import JapanTaxLaw.LocalTax14_16TwoStrictSpec

/- Kernel-decided boundary checks for 「定により徴収することができる金額は、第一号に掲げる金額から第二号に掲げる金額を控除した額をこえることができない。一前項の譲渡に係る財産の換価代金から同項に規」. -/
namespace JapanTaxLaw.LocalTax14_16TwoStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 1 = false := by decide  -- threshold_below
example : inScopeBool 2 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 3 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 2 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 3 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 3 ↔ specInScope 3 := agree_scope 3
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax14_16TwoStrict
