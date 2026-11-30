import JapanTaxLaw.FracVal54109efe3cSpec

namespace JapanTaxLaw.FracVal54109efe3c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 3 = 1 := by decide
example : specApply 3 = applyFraction 3 := agree 3

end JapanTaxLaw.FracVal54109efe3c
