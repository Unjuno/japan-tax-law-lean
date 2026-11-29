import JapanTaxLaw.ContentDeduct095737d9afSpec

namespace JapanTaxLaw.ContentDeduct095737d9af

example : deduction = 1500000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (1500000 + 5) = 1500000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (1500000 - 1) = 0 := by decide
example : afterDeduction true (1500000) = 0 := by decide
example : afterDeduction true (1500000 + 7) = 7 := by decide
example : specDeduction true (1500000 + 7) = afterDeduction true (1500000 + 7) := agree_spec_impl true (1500000 + 7)

end JapanTaxLaw.ContentDeduct095737d9af
