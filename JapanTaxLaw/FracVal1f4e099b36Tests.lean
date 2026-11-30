import JapanTaxLaw.FracVal1f4e099b36Spec

namespace JapanTaxLaw.FracVal1f4e099b36

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 4 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal1f4e099b36
