import JapanTaxLaw.FracVal56535c62b2Spec

namespace JapanTaxLaw.FracVal56535c62b2

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 50 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal56535c62b2
