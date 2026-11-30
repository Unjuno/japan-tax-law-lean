import JapanTaxLaw.FracVal1be7cc5033Spec

namespace JapanTaxLaw.FracVal1be7cc5033

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 50 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal1be7cc5033
