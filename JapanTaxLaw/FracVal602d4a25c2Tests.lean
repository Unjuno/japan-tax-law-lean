import JapanTaxLaw.FracVal602d4a25c2Spec

namespace JapanTaxLaw.FracVal602d4a25c2

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 1 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal602d4a25c2
