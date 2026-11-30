import JapanTaxLaw.DeductUnresb5ac89f85bSpec

namespace JapanTaxLaw.DeductUnresb5ac89f85b

example : deduction = 1 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (1 + 5) = 1 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (1 - 1) = 0 := by decide
example : afterDeduction true (1) = 0 := by decide
example : afterDeduction true (1 + 7) = 7 := by decide
example : specDeduction true (1 + 7) = afterDeduction true (1 + 7) := agree_spec_impl true (1 + 7)

end JapanTaxLaw.DeductUnresb5ac89f85b
