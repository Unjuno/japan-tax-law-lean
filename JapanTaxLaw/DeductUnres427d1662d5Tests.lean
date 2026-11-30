import JapanTaxLaw.DeductUnres427d1662d5Spec

namespace JapanTaxLaw.DeductUnres427d1662d5

example : deduction = 50000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (50000 + 5) = 50000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (50000 - 1) = 0 := by decide
example : afterDeduction true (50000) = 0 := by decide
example : afterDeduction true (50000 + 7) = 7 := by decide
example : specDeduction true (50000 + 7) = afterDeduction true (50000 + 7) := agree_spec_impl true (50000 + 7)

end JapanTaxLaw.DeductUnres427d1662d5
