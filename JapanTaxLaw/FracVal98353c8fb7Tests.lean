import JapanTaxLaw.FracVal98353c8fb7Spec

namespace JapanTaxLaw.FracVal98353c8fb7

example : applyFraction 0 = 0 := zero_base
example : applyFraction 12 = 10 := by decide
example : specApply 12 = applyFraction 12 := agree 12

end JapanTaxLaw.FracVal98353c8fb7
