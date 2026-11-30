import JapanTaxLaw.FracVal4b1c537da0Spec

namespace JapanTaxLaw.FracVal4b1c537da0

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 50 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal4b1c537da0
