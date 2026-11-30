import JapanTaxLaw.DeductUnres8782a10063Spec

namespace JapanTaxLaw.DeductUnres8782a10063

example : deduction = 15000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (15000 + 5) = 15000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (15000 - 1) = 0 := by decide
example : afterDeduction true (15000) = 0 := by decide
example : afterDeduction true (15000 + 7) = 7 := by decide
example : specDeduction true (15000 + 7) = afterDeduction true (15000 + 7) := agree_spec_impl true (15000 + 7)

end JapanTaxLaw.DeductUnres8782a10063
