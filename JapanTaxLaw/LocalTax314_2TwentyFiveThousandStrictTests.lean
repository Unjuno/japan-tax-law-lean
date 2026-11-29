import JapanTaxLaw.LocalTax314_2TwentyFiveThousandStrictSpec

/- Kernel-decided boundary checks for 「額が二万五千円を超える場合には、二万五千円）」. -/
namespace JapanTaxLaw.LocalTax314_2TwentyFiveThousandStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 24_999 = false := by decide  -- threshold_below
example : inScopeBool 25_000 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 25_001 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 25_000 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 25_001 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 25_001 ↔ specInScope 25_001 := agree_scope 25_001
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax314_2TwentyFiveThousandStrict
