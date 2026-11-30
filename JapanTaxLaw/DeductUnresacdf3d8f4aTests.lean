import JapanTaxLaw.DeductUnresacdf3d8f4aSpec

namespace JapanTaxLaw.DeductUnresacdf3d8f4a

example : deduction = 40000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (40000 + 5) = 40000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (40000 - 1) = 0 := by decide
example : afterDeduction true (40000) = 0 := by decide
example : afterDeduction true (40000 + 7) = 7 := by decide
example : specDeduction true (40000 + 7) = afterDeduction true (40000 + 7) := agree_spec_impl true (40000 + 7)

end JapanTaxLaw.DeductUnresacdf3d8f4a
