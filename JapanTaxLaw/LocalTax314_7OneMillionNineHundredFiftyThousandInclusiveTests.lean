import JapanTaxLaw.LocalTax314_7OneMillionNineHundredFiftyThousandInclusiveSpec

/- Kernel-decided boundary checks for 「いて「人的控除差調整額」という。）を控除した金額が零以上であるとき当該控除後の金額について、次の表の上欄に掲げる金額の区分に応じ、それぞれ同表の下欄に掲げる割合百九十五万円以下」. -/
namespace JapanTaxLaw.LocalTax314_7OneMillionNineHundredFiftyThousandInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 1_949_999 = true := by decide  -- threshold_below
example : inScopeBool 1_950_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 1_950_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 1_950_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 1_950_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 1_950_000 ↔ specInScope 1_950_000 := agree_scope 1_950_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax314_7OneMillionNineHundredFiftyThousandInclusive
