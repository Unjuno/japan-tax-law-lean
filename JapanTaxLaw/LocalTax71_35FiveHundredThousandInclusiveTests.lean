import JapanTaxLaw.LocalTax71_35FiveHundredThousandInclusiveSpec

/- Kernel-decided boundary checks for 「乗じて計算した金額の合計額から累積納入税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相」. -/
namespace JapanTaxLaw.LocalTax71_35FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 499_999 = true := by decide  -- threshold_below
example : inScopeBool 500_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 500_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 500_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 500_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 500_000 ↔ specInScope 500_000 := agree_scope 500_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax71_35FiveHundredThousandInclusive
