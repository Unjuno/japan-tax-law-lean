import JapanTaxLaw.DeductUnres20116402fbSpec

namespace JapanTaxLaw.DeductUnres20116402fb

example : deduction = 25000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (25000 + 5) = 25000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (25000 - 1) = 0 := by decide
example : afterDeduction true (25000) = 0 := by decide
example : afterDeduction true (25000 + 7) = 7 := by decide
example : specDeduction true (25000 + 7) = afterDeduction true (25000 + 7) := agree_spec_impl true (25000 + 7)

end JapanTaxLaw.DeductUnres20116402fb
