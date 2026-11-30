import JapanTaxLaw.LocalTax144_37FalseReportFineFiveHundredThousandInclusiveSpec

/- Kernel-decided boundary checks for 「一年以下の拘禁刑又は五十万円以下の罰金に処する。一第百四十四条の三十四第一項から第三項までの規定による届出をせず、又は偽つたとき。二第百四十四条の三十五第一項から第三項までの規定による報」. -/
namespace JapanTaxLaw.LocalTax144_37FalseReportFineFiveHundredThousandInclusive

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

end JapanTaxLaw.LocalTax144_37FalseReportFineFiveHundredThousandInclusive
