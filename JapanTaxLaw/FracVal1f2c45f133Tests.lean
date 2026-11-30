import JapanTaxLaw.FracVal1f2c45f133Spec

namespace JapanTaxLaw.FracVal1f2c45f133

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal1f2c45f133
