import JapanTaxLaw.FracVal56bc064068Spec

namespace JapanTaxLaw.FracVal56bc064068

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 2 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal56bc064068
