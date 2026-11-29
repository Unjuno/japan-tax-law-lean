import JapanTaxLaw.LocalTax295OneMillionThreeHundredFiftyThousandStrictSpec

/- Kernel-decided boundary checks for 「額が百三十五万円を超える場合を除く。）」. -/
namespace JapanTaxLaw.LocalTax295OneMillionThreeHundredFiftyThousandStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 1_349_999 = false := by decide  -- threshold_below
example : inScopeBool 1_350_000 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 1_350_001 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 1_350_000 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 1_350_001 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 1_350_001 ↔ specInScope 1_350_001 := agree_scope 1_350_001
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax295OneMillionThreeHundredFiftyThousandStrict
