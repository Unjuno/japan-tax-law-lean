import JapanTaxLaw.ContentDeduct0f478eb486Spec

namespace JapanTaxLaw.ContentDeduct0f478eb486

example : deduction = 35000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (35000 + 5) = 35000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (35000 - 1) = 0 := by decide
example : afterDeduction true (35000) = 0 := by decide
example : afterDeduction true (35000 + 7) = 7 := by decide
example : specDeduction true (35000 + 7) = afterDeduction true (35000 + 7) := agree_spec_impl true (35000 + 7)

end JapanTaxLaw.ContentDeduct0f478eb486
