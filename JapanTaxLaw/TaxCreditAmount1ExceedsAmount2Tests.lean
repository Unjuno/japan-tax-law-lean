import JapanTaxLaw.TaxCreditAmount1ExceedsAmount2Spec

namespace JapanTaxLaw.TaxCreditAmount1ExceedsAmount2
example : applies 0 0 = false := by decide
example : applies 1 0 = true := by decide
example : applies 0 1 = false := by decide
example : applies 5 5 = false := by decide
example : applies 4 5 = false := by decide
example : applies 6 5 = true := by decide
example : (if applies 5 5 then 1 else 0) = 0 := by decide
example : specApplies 5 5 = false := by decide
example (a b : Nat) : applies a b = specApplies a b := agree_amount_order a b
end JapanTaxLaw.TaxCreditAmount1ExceedsAmount2
