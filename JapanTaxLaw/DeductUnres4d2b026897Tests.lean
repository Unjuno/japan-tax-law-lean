import JapanTaxLaw.DeductUnres4d2b026897Spec

namespace JapanTaxLaw.DeductUnres4d2b026897

example : deduction = 6600000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (6600000 + 5) = 6600000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (6600000 - 1) = 0 := by decide
example : afterDeduction true (6600000) = 0 := by decide
example : afterDeduction true (6600000 + 7) = 7 := by decide
example : specDeduction true (6600000 + 7) = afterDeduction true (6600000 + 7) := agree_spec_impl true (6600000 + 7)

end JapanTaxLaw.DeductUnres4d2b026897
