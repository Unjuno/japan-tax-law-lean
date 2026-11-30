import JapanTaxLaw.DeductUnresdeae269b5cSpec

namespace JapanTaxLaw.DeductUnresdeae269b5c

example : deduction = 8000000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (8000000 + 5) = 8000000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (8000000 - 1) = 0 := by decide
example : afterDeduction true (8000000) = 0 := by decide
example : afterDeduction true (8000000 + 7) = 7 := by decide
example : specDeduction true (8000000 + 7) = afterDeduction true (8000000 + 7) := agree_spec_impl true (8000000 + 7)

end JapanTaxLaw.DeductUnresdeae269b5c
