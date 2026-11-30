import JapanTaxLaw.FracVal25f4512f98Spec

namespace JapanTaxLaw.FracVal25f4512f98

example : applyFraction 0 = 0 := zero_base
example : applyFraction 17 = 10 := by decide
example : specApply 17 = applyFraction 17 := agree 17

end JapanTaxLaw.FracVal25f4512f98
