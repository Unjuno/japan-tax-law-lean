import JapanTaxLaw.DeductUnresf3a88f656eSpec

namespace JapanTaxLaw.DeductUnresf3a88f656e

example : deduction = 1000000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (1000000 + 5) = 1000000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (1000000 - 1) = 0 := by decide
example : afterDeduction true (1000000) = 0 := by decide
example : afterDeduction true (1000000 + 7) = 7 := by decide
example : specDeduction true (1000000 + 7) = afterDeduction true (1000000 + 7) := agree_spec_impl true (1000000 + 7)

end JapanTaxLaw.DeductUnresf3a88f656e
