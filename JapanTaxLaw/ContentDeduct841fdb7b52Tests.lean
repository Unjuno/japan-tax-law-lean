import JapanTaxLaw.ContentDeduct841fdb7b52Spec

namespace JapanTaxLaw.ContentDeduct841fdb7b52

example : deduction = 4000000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (4000000 + 5) = 4000000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (4000000 - 1) = 0 := by decide
example : afterDeduction true (4000000) = 0 := by decide
example : afterDeduction true (4000000 + 7) = 7 := by decide
example : specDeduction true (4000000 + 7) = afterDeduction true (4000000 + 7) := agree_spec_impl true (4000000 + 7)

end JapanTaxLaw.ContentDeduct841fdb7b52
