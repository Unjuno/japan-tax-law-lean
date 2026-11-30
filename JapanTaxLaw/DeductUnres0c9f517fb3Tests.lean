import JapanTaxLaw.DeductUnres0c9f517fb3Spec

namespace JapanTaxLaw.DeductUnres0c9f517fb3

example : deduction = 3600000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (3600000 + 5) = 3600000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (3600000 - 1) = 0 := by decide
example : afterDeduction true (3600000) = 0 := by decide
example : afterDeduction true (3600000 + 7) = 7 := by decide
example : specDeduction true (3600000 + 7) = afterDeduction true (3600000 + 7) := agree_spec_impl true (3600000 + 7)

end JapanTaxLaw.DeductUnres0c9f517fb3
