import JapanTaxLaw.DeductUnresf317e46bdfSpec

namespace JapanTaxLaw.DeductUnresf317e46bdf

example : deduction = 20000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (20000 + 5) = 20000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (20000 - 1) = 0 := by decide
example : afterDeduction true (20000) = 0 := by decide
example : afterDeduction true (20000 + 7) = 7 := by decide
example : specDeduction true (20000 + 7) = afterDeduction true (20000 + 7) := agree_spec_impl true (20000 + 7)

end JapanTaxLaw.DeductUnresf317e46bdf
