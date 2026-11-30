import JapanTaxLaw.FracVal3ac1a4a3f9Spec

namespace JapanTaxLaw.FracVal3ac1a4a3f9

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal3ac1a4a3f9
