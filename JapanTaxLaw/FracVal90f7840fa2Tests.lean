import JapanTaxLaw.FracVal90f7840fa2Spec

namespace JapanTaxLaw.FracVal90f7840fa2

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 942 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal90f7840fa2
