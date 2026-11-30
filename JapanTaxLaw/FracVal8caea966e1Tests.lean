import JapanTaxLaw.FracVal8caea966e1Spec

namespace JapanTaxLaw.FracVal8caea966e1

example : applyFraction 0 = 0 := zero_base
example : applyFraction 94 = 6 := by decide
example : specApply 94 = applyFraction 94 := agree 94

end JapanTaxLaw.FracVal8caea966e1
