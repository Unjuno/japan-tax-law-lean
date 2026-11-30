import JapanTaxLaw.FracVal577c1efe07Spec

namespace JapanTaxLaw.FracVal577c1efe07

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 70 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal577c1efe07
