import JapanTaxLaw.FracVal8ed6f0a053Spec

namespace JapanTaxLaw.FracVal8ed6f0a053

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal8ed6f0a053
