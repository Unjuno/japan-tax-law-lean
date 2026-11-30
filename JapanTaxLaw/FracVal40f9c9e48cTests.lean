import JapanTaxLaw.FracVal40f9c9e48cSpec

namespace JapanTaxLaw.FracVal40f9c9e48c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 57 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal40f9c9e48c
