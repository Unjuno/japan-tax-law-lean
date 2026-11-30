import JapanTaxLaw.FracVal318f8851f6Spec

namespace JapanTaxLaw.FracVal318f8851f6

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 25 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal318f8851f6
