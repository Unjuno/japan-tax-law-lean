import JapanTaxLaw.ContentDeduct46619d9064Spec

namespace JapanTaxLaw.ContentDeduct46619d9064

example : deduction = 580000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (580000 + 5) = 580000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (580000 - 1) = 0 := by decide
example : afterDeduction true (580000) = 0 := by decide
example : afterDeduction true (580000 + 7) = 7 := by decide
example : specDeduction true (580000 + 7) = afterDeduction true (580000 + 7) := agree_spec_impl true (580000 + 7)

end JapanTaxLaw.ContentDeduct46619d9064
