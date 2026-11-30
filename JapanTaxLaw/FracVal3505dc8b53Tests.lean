import JapanTaxLaw.FracVal3505dc8b53Spec

namespace JapanTaxLaw.FracVal3505dc8b53

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal3505dc8b53
