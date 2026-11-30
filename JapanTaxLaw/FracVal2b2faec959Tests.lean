import JapanTaxLaw.FracVal2b2faec959Spec

namespace JapanTaxLaw.FracVal2b2faec959

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal2b2faec959
