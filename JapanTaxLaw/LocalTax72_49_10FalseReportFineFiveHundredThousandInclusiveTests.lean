import JapanTaxLaw.LocalTax72_49_10FalseReportFineFiveHundredThousandInclusiveSpec

/- Kernel-decided boundary checks for 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第七十二条の四十九の五第一項の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二第七十二条の四十九の五第一項の規定に」. -/
namespace JapanTaxLaw.LocalTax72_49_10FalseReportFineFiveHundredThousandInclusive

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

end JapanTaxLaw.LocalTax72_49_10FalseReportFineFiveHundredThousandInclusive
