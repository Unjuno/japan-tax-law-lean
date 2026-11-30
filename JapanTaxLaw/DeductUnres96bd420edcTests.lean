import JapanTaxLaw.DeductUnres96bd420edcSpec

namespace JapanTaxLaw.DeductUnres96bd420edc

example : deduction = 10000000 := by rfl
example : afterDeduction false 0 = 0 := by rfl
example : afterDeduction false (10000000 + 5) = 10000000 + 5 := by rfl
example : afterDeduction true 0 = 0 := by decide
example : afterDeduction true (10000000 - 1) = 0 := by decide
example : afterDeduction true (10000000) = 0 := by decide
example : afterDeduction true (10000000 + 7) = 7 := by decide
example : specDeduction true (10000000 + 7) = afterDeduction true (10000000 + 7) := agree_spec_impl true (10000000 + 7)

end JapanTaxLaw.DeductUnres96bd420edc
