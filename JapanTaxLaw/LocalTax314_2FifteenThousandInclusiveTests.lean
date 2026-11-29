import JapanTaxLaw.LocalTax314_2FifteenThousandInclusiveSpec

/- Kernel-decided boundary checks for 「命保険料の払込みに充てた場合には、当該剰余金又は割戻金の額（旧生命保険料に係る部分の金額に限る。）を控除した残額。以下（２）及び（３）（ｉｉ）において同じ。）が一万五千円以下である場合」. -/
namespace JapanTaxLaw.LocalTax314_2FifteenThousandInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 14_999 = true := by decide  -- threshold_below
example : inScopeBool 15_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 15_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 15_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 15_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 15_000 ↔ specInScope 15_000 := agree_scope 15_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax314_2FifteenThousandInclusive
