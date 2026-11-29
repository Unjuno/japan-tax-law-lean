import JapanTaxLaw.LocalTax314_2TwentyEightThousandStrictSpec

/- Kernel-decided boundary checks for 「当該合計額が二万八千円を超える場合に」. -/
namespace JapanTaxLaw.LocalTax314_2TwentyEightThousandStrict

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
example (total : Nat) : inScope total ↔ specInScope total := agree_scope total

end JapanTaxLaw.LocalTax314_2TwentyEightThousandStrict
