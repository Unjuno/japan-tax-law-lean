import JapanTaxLaw.FracVal51b4b2d8f5Spec

namespace JapanTaxLaw.FracVal51b4b2d8f5

example : applyFraction 0 = 0 := zero_base
example : applyFraction 21 = 10 := by decide
example : specApply 21 = applyFraction 21 := agree 21

end JapanTaxLaw.FracVal51b4b2d8f5
