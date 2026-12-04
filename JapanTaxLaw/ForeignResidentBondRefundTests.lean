import JapanTaxLaw.ForeignResidentBondRefundSpec

/-! Boundary examples for the pinned ten-percent slice. -/

namespace JapanTaxLaw.ForeignResidentBondRefund

example : specRefund 1000 500 1 2 = 475 := by decide
example : specRefund 1000 500 2 2 = 950 := by decide
example : specRefund 1000 500 0 2 = 0 := by decide
example : specRefund 1000 500 1 0 = 0 := by decide
example : specRefund 100 2000 1 2 = 0 := by decide
example : refund 1000 500 1 2 = 475 := by decide

#check related_model_agrees

end JapanTaxLaw.ForeignResidentBondRefund
