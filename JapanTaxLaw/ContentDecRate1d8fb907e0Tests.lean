import JapanTaxLaw.ContentDecRate1d8fb907e0Spec

namespace JapanTaxLaw.ContentDecRate1d8fb907e0

example : rate.den = 1000 := by decide
example : amount 0 = 0 := by decide
example : amount 1000 = 675 := by decide
example : specAmount 1_000 = amount 1_000 := agree_spec_impl 1_000
example : specAmount 7 = amount 7 := agree_spec_impl 7

end JapanTaxLaw.ContentDecRate1d8fb907e0
