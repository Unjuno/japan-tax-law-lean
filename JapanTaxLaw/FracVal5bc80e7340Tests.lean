import JapanTaxLaw.FracVal5bc80e7340Spec

namespace JapanTaxLaw.FracVal5bc80e7340

example : applyFraction 0 = 0 := zero_base
example : applyFraction 22 = 10 := by decide
example : specApply 22 = applyFraction 22 := agree 22

end JapanTaxLaw.FracVal5bc80e7340
