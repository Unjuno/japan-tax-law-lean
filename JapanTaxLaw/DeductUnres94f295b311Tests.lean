import JapanTaxLaw.DeductUnres94f295b311Spec

namespace JapanTaxLaw.DeductUnres94f295b311

example : deduction = 20000000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (20000000 + 5) = 20000000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (20000000 - 1) = 0 := by decide
example : afterDeduction true (20000000) = 0 := by decide
example : afterDeduction true (20000000 + 7) = 7 := by decide
example : specDeduction true (20000000 + 7) = afterDeduction true (20000000 + 7) := agree_spec_impl true (20000000 + 7)

end JapanTaxLaw.DeductUnres94f295b311
