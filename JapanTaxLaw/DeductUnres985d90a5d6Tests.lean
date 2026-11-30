import JapanTaxLaw.DeductUnres985d90a5d6Spec

namespace JapanTaxLaw.DeductUnres985d90a5d6

example : deduction = 1900000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (1900000 + 5) = 1900000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (1900000 - 1) = 0 := by decide
example : afterDeduction true (1900000) = 0 := by decide
example : afterDeduction true (1900000 + 7) = 7 := by decide
example : specDeduction true (1900000 + 7) = afterDeduction true (1900000 + 7) := agree_spec_impl true (1900000 + 7)

end JapanTaxLaw.DeductUnres985d90a5d6
