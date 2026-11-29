import JapanTaxLaw.ContentDeduct95de38549eSpec

namespace JapanTaxLaw.ContentDeduct95de38549e

example : deduction = 300000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (300000 + 5) = 300000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (300000 - 1) = 0 := by decide
example : afterDeduction true (300000) = 0 := by decide
example : afterDeduction true (300000 + 7) = 7 := by decide
example : specDeduction true (300000 + 7) = afterDeduction true (300000 + 7) := agree_spec_impl true (300000 + 7)

end JapanTaxLaw.ContentDeduct95de38549e
