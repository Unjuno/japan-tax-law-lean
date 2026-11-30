import JapanTaxLaw.FracVal0f7aaac7a2Spec

namespace JapanTaxLaw.FracVal0f7aaac7a2

example : applyFraction 0 = 0 := zero_base
example : applyFraction 12 = 10 := by decide
example : specApply 12 = applyFraction 12 := agree 12

end JapanTaxLaw.FracVal0f7aaac7a2
