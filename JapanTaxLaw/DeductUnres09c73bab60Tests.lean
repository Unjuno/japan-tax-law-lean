import JapanTaxLaw.DeductUnres09c73bab60Spec

namespace JapanTaxLaw.DeductUnres09c73bab60

example : deduction = 32000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (32000 + 5) = 32000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (32000 - 1) = 0 := by decide
example : afterDeduction true (32000) = 0 := by decide
example : afterDeduction true (32000 + 7) = 7 := by decide
example : specDeduction true (32000 + 7) = afterDeduction true (32000 + 7) := agree_spec_impl true (32000 + 7)

end JapanTaxLaw.DeductUnres09c73bab60
