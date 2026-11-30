import JapanTaxLaw.DeductUnresbef16b5c11Spec

namespace JapanTaxLaw.DeductUnresbef16b5c11

example : deduction = 40000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (40000 + 5) = 40000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (40000 - 1) = 0 := by decide
example : afterDeduction true (40000) = 0 := by decide
example : afterDeduction true (40000 + 7) = 7 := by decide
example : specDeduction true (40000 + 7) = afterDeduction true (40000 + 7) := agree_spec_impl true (40000 + 7)

end JapanTaxLaw.DeductUnresbef16b5c11
