import JapanTaxLaw.ContentDecRate473625360fSpec

namespace JapanTaxLaw.ContentDecRate473625360f

example : rate.den = 1000 := by decide
example : amount 0 = 0 := by decide
example : amount 1000 = 21 := by decide
example : specAmount 1_000 = amount 1_000 := agree_spec_impl 1_000
example : specAmount 7 = amount 7 := agree_spec_impl 7

end JapanTaxLaw.ContentDecRate473625360f
