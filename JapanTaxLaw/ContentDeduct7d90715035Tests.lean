import JapanTaxLaw.ContentDeduct7d90715035Spec

namespace JapanTaxLaw.ContentDeduct7d90715035

example : deduction = 1850000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (1850000 + 5) = 1850000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (1850000 - 1) = 0 := by decide
example : afterDeduction true (1850000) = 0 := by decide
example : afterDeduction true (1850000 + 7) = 7 := by decide
example : specDeduction true (1850000 + 7) = afterDeduction true (1850000 + 7) := agree_spec_impl true (1850000 + 7)

end JapanTaxLaw.ContentDeduct7d90715035
