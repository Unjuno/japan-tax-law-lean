import JapanTaxLaw.FracVal11da07cfe3Spec

namespace JapanTaxLaw.FracVal11da07cfe3

example : applyFraction 0 = 0 := zero_base
example : applyFraction 21 = 10 := by decide
example : specApply 21 = applyFraction 21 := agree 21

end JapanTaxLaw.FracVal11da07cfe3
