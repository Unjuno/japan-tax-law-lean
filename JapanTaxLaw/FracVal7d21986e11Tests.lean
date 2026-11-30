import JapanTaxLaw.FracVal7d21986e11Spec

namespace JapanTaxLaw.FracVal7d21986e11

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal7d21986e11
