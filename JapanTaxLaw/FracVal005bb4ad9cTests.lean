import JapanTaxLaw.FracVal005bb4ad9cSpec

namespace JapanTaxLaw.FracVal005bb4ad9c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal005bb4ad9c
