import JapanTaxLaw.ContentDeduct1521eee35dSpec

namespace JapanTaxLaw.ContentDeduct1521eee35d

example : deduction = 100000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (100000 + 5) = 100000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (100000 - 1) = 0 := by decide
example : afterDeduction true (100000) = 0 := by decide
example : afterDeduction true (100000 + 7) = 7 := by decide
example : specDeduction true (100000 + 7) = afterDeduction true (100000 + 7) := agree_spec_impl true (100000 + 7)

end JapanTaxLaw.ContentDeduct1521eee35d
