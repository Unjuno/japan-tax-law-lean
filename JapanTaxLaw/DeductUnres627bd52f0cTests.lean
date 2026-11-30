import JapanTaxLaw.DeductUnres627bd52f0cSpec

namespace JapanTaxLaw.DeductUnres627bd52f0c

example : deduction = 60000000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (60000000 + 5) = 60000000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (60000000 - 1) = 0 := by decide
example : afterDeduction true (60000000) = 0 := by decide
example : afterDeduction true (60000000 + 7) = 7 := by decide
example : specDeduction true (60000000 + 7) = afterDeduction true (60000000 + 7) := agree_spec_impl true (60000000 + 7)

end JapanTaxLaw.DeductUnres627bd52f0c
