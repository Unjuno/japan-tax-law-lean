import JapanTaxLaw.DeductUnres778a33d73dSpec

namespace JapanTaxLaw.DeductUnres778a33d73d

example : deduction = 2000000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (2000000 + 5) = 2000000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (2000000 - 1) = 0 := by decide
example : afterDeduction true (2000000) = 0 := by decide
example : afterDeduction true (2000000 + 7) = 7 := by decide
example : specDeduction true (2000000 + 7) = afterDeduction true (2000000 + 7) := agree_spec_impl true (2000000 + 7)

end JapanTaxLaw.DeductUnres778a33d73d
