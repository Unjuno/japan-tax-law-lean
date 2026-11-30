import JapanTaxLaw.FracVal22e1cf0ef8Spec

namespace JapanTaxLaw.FracVal22e1cf0ef8

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal22e1cf0ef8
