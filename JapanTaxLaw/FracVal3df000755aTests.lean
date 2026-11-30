import JapanTaxLaw.FracVal3df000755aSpec

namespace JapanTaxLaw.FracVal3df000755a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal3df000755a
