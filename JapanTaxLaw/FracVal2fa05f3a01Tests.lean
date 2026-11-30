import JapanTaxLaw.FracVal2fa05f3a01Spec

namespace JapanTaxLaw.FracVal2fa05f3a01

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 108 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal2fa05f3a01
