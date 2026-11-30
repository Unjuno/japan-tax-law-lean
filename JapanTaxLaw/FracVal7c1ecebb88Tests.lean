import JapanTaxLaw.FracVal7c1ecebb88Spec

namespace JapanTaxLaw.FracVal7c1ecebb88

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 50 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal7c1ecebb88
