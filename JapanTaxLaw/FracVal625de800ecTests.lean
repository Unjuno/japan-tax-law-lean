import JapanTaxLaw.FracVal625de800ecSpec

namespace JapanTaxLaw.FracVal625de800ec

example : applyFraction 0 = 0 := zero_base
example : applyFraction 21 = 10 := by decide
example : specApply 21 = applyFraction 21 := agree 21

end JapanTaxLaw.FracVal625de800ec
