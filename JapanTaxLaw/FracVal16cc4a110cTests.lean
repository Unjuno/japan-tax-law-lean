import JapanTaxLaw.FracVal16cc4a110cSpec

namespace JapanTaxLaw.FracVal16cc4a110c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal16cc4a110c
