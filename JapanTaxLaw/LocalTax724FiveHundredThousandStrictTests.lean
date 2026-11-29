import JapanTaxLaw.LocalTax724FiveHundredThousandStrictSpec

/- Kernel-decided boundary checks for 「万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、五十万円を超える額でその免れた税額に」. -/
namespace JapanTaxLaw.LocalTax724FiveHundredThousandStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 499_999 = false := by decide  -- threshold_below
example : inScopeBool 500_000 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 500_001 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 500_000 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 500_001 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 500_001 ↔ specInScope 500_001 := agree_scope 500_001
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax724FiveHundredThousandStrict
