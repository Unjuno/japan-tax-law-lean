import JapanTaxLaw.DeductUnres59b2b8d805Spec

namespace JapanTaxLaw.DeductUnres59b2b8d805

example : deduction = 7200000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (7200000 + 5) = 7200000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (7200000 - 1) = 0 := by decide
example : afterDeduction true (7200000) = 0 := by decide
example : afterDeduction true (7200000 + 7) = 7 := by decide
example : specDeduction true (7200000 + 7) = afterDeduction true (7200000 + 7) := agree_spec_impl true (7200000 + 7)

end JapanTaxLaw.DeductUnres59b2b8d805
