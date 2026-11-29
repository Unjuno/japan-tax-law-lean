import JapanTaxLaw.ContentDeductc57e0f3da1Spec

namespace JapanTaxLaw.ContentDeductc57e0f3da1

example : deduction = 750000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (750000 + 5) = 750000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (750000 - 1) = 0 := by decide
example : afterDeduction true (750000) = 0 := by decide
example : afterDeduction true (750000 + 7) = 7 := by decide
example : specDeduction true (750000 + 7) = afterDeduction true (750000 + 7) := agree_spec_impl true (750000 + 7)

end JapanTaxLaw.ContentDeductc57e0f3da1
