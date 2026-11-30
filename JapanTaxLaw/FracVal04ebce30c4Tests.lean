import JapanTaxLaw.FracVal04ebce30c4Spec

namespace JapanTaxLaw.FracVal04ebce30c4

example : applyFraction 0 = 0 := zero_base
example : applyFraction 17 = 10 := by decide
example : specApply 17 = applyFraction 17 := agree 17

end JapanTaxLaw.FracVal04ebce30c4
