import JapanTaxLaw.FracVal835a958f4cSpec

namespace JapanTaxLaw.FracVal835a958f4c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 80 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal835a958f4c
