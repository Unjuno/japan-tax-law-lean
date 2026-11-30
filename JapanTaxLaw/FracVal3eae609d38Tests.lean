import JapanTaxLaw.FracVal3eae609d38Spec

namespace JapanTaxLaw.FracVal3eae609d38

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal3eae609d38
