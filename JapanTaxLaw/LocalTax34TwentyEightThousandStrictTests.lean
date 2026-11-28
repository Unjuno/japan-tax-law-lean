import JapanTaxLaw.LocalTax34TwentyEightThousandStrictSpec

/- Kernel-decided boundary checks for 「それぞれ次に定める金額の合計額（当該合計額が二万八千円を超える」. -/
namespace JapanTaxLaw.LocalTax34TwentyEightThousandStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 27_999 = false := by decide  -- threshold_below
example : inScopeBool 28_000 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 28_001 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 28_000 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 28_001 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 28_001 ↔ specInScope 28_001 := agree_scope 28_001
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax34TwentyEightThousandStrict
