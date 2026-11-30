import JapanTaxLaw.DeductUnres7c9e2bc848Spec

namespace JapanTaxLaw.DeductUnres7c9e2bc848

example : deduction = 10000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (10000 + 5) = 10000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (10000 - 1) = 0 := by decide
example : afterDeduction true (10000) = 0 := by decide
example : afterDeduction true (10000 + 7) = 7 := by decide
example : specDeduction true (10000 + 7) = afterDeduction true (10000 + 7) := agree_spec_impl true (10000 + 7)

end JapanTaxLaw.DeductUnres7c9e2bc848
