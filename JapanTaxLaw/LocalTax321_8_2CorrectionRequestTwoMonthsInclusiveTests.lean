import JapanTaxLaw.LocalTax321_8_2CorrectionRequestTwoMonthsInclusiveSpec

/- Kernel-decided boundary checks for 「国の税務官署が当該更正の通知をした日から二月以内に限り、総務省令の定めるところにより、市町村長に対し、当該法人税額又は法人税割額につき、更正の請求をすることができる。」. -/
namespace JapanTaxLaw.LocalTax321_8_2CorrectionRequestTwoMonthsInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 1 = true := by decide  -- threshold_below
example : inScopeBool 2 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 3 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 2 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 3 := by unfold inScope; decide  -- outside (Prop)
example : inScope 2 ↔ specInScope 2 := agree_scope 2
example (months : Nat) : inScope months ↔ specInScope months := agree_scope months

end JapanTaxLaw.LocalTax321_8_2CorrectionRequestTwoMonthsInclusive
