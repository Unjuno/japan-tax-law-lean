import JapanTaxLaw.FracVal7aa7b990b5Spec

namespace JapanTaxLaw.FracVal7aa7b990b5

example : applyFraction 0 = 0 := zero_base
example : applyFraction 85 = 5 := by decide
example : specApply 85 = applyFraction 85 := agree 85

end JapanTaxLaw.FracVal7aa7b990b5
