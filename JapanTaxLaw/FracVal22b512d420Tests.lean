import JapanTaxLaw.FracVal22b512d420Spec

namespace JapanTaxLaw.FracVal22b512d420

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 10 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal22b512d420
