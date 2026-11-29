import JapanTaxLaw.ContentDeductcd0b0d9523Spec

namespace JapanTaxLaw.ContentDeductcd0b0d9523

example : deduction = 1500000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (1500000 + 5) = 1500000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (1500000 - 1) = 0 := by decide
example : afterDeduction true (1500000) = 0 := by decide
example : afterDeduction true (1500000 + 7) = 7 := by decide
example : specDeduction true (1500000 + 7) = afterDeduction true (1500000 + 7) := agree_spec_impl true (1500000 + 7)

end JapanTaxLaw.ContentDeductcd0b0d9523
