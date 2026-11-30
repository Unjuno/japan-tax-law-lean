import JapanTaxLaw.FracVal40b9ce4b64Spec

namespace JapanTaxLaw.FracVal40b9ce4b64

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal40b9ce4b64
