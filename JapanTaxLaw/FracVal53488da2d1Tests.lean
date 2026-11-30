import JapanTaxLaw.FracVal53488da2d1Spec

namespace JapanTaxLaw.FracVal53488da2d1

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal53488da2d1
