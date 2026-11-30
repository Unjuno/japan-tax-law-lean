import JapanTaxLaw.FracVal04ee21c89aSpec

namespace JapanTaxLaw.FracVal04ee21c89a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal04ee21c89a
