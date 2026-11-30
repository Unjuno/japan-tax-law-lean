import JapanTaxLaw.FracVal68adda02f7Spec

namespace JapanTaxLaw.FracVal68adda02f7

example : applyFraction 0 = 0 := zero_base
example : applyFraction 12 = 10 := by decide
example : specApply 12 = applyFraction 12 := agree 12

end JapanTaxLaw.FracVal68adda02f7
