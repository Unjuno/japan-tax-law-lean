import JapanTaxLaw.DeductUnresc507f51ecbSpec

namespace JapanTaxLaw.DeductUnresc507f51ecb

example : deduction = 12000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (12000 + 5) = 12000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (12000 - 1) = 0 := by decide
example : afterDeduction true (12000) = 0 := by decide
example : afterDeduction true (12000 + 7) = 7 := by decide
example : specDeduction true (12000 + 7) = afterDeduction true (12000 + 7) := agree_spec_impl true (12000 + 7)

end JapanTaxLaw.DeductUnresc507f51ecb
