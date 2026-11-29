import JapanTaxLaw.ContentDeducte42a5d7101Spec

namespace JapanTaxLaw.ContentDeducte42a5d7101

example : deduction = 13000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (13000 + 5) = 13000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (13000 - 1) = 0 := by decide
example : afterDeduction true (13000) = 0 := by decide
example : afterDeduction true (13000 + 7) = 7 := by decide
example : specDeduction true (13000 + 7) = afterDeduction true (13000 + 7) := agree_spec_impl true (13000 + 7)

end JapanTaxLaw.ContentDeducte42a5d7101
