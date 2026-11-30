import JapanTaxLaw.FracVal1ea241d4c2Spec

namespace JapanTaxLaw.FracVal1ea241d4c2

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 25 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal1ea241d4c2
