import JapanTaxLaw.FracVal2b82d75122Spec

namespace JapanTaxLaw.FracVal2b82d75122

example : applyFraction 0 = 0 := zero_base
example : applyFraction 5 = 3 := by decide
example : specApply 5 = applyFraction 5 := agree 5

end JapanTaxLaw.FracVal2b82d75122
