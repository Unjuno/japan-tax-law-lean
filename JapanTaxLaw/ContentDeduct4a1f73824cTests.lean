import JapanTaxLaw.ContentDeduct4a1f73824cSpec

namespace JapanTaxLaw.ContentDeduct4a1f73824c

example : deduction = 500000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (500000 + 5) = 500000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (500000 - 1) = 0 := by decide
example : afterDeduction true (500000) = 0 := by decide
example : afterDeduction true (500000 + 7) = 7 := by decide
example : specDeduction true (500000 + 7) = afterDeduction true (500000 + 7) := agree_spec_impl true (500000 + 7)

end JapanTaxLaw.ContentDeduct4a1f73824c
