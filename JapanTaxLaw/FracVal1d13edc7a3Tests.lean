import JapanTaxLaw.FracVal1d13edc7a3Spec

namespace JapanTaxLaw.FracVal1d13edc7a3

example : applyFraction 0 = 0 := zero_base
example : applyFraction 12 = 10 := by decide
example : specApply 12 = applyFraction 12 := agree 12

end JapanTaxLaw.FracVal1d13edc7a3
