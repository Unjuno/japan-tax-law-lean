import JapanTaxLaw.DeductUnresa4264975c5Spec

namespace JapanTaxLaw.DeductUnresa4264975c5

example : deduction = 2500000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (2500000 + 5) = 2500000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (2500000 - 1) = 0 := by decide
example : afterDeduction true (2500000) = 0 := by decide
example : afterDeduction true (2500000 + 7) = 7 := by decide
example : specDeduction true (2500000 + 7) = afterDeduction true (2500000 + 7) := agree_spec_impl true (2500000 + 7)

end JapanTaxLaw.DeductUnresa4264975c5
