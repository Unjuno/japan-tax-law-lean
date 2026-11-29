import JapanTaxLaw.ContentDeductbaa3e86c6bSpec

namespace JapanTaxLaw.ContentDeductbaa3e86c6b

example : deduction = 550000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (550000 + 5) = 550000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (550000 - 1) = 0 := by decide
example : afterDeduction true (550000) = 0 := by decide
example : afterDeduction true (550000 + 7) = 7 := by decide
example : specDeduction true (550000 + 7) = afterDeduction true (550000 + 7) := agree_spec_impl true (550000 + 7)

end JapanTaxLaw.ContentDeductbaa3e86c6b
