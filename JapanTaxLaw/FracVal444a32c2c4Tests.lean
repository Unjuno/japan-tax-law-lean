import JapanTaxLaw.FracVal444a32c2c4Spec

namespace JapanTaxLaw.FracVal444a32c2c4

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal444a32c2c4
