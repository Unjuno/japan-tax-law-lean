import JapanTaxLaw.FracVal3a988688daSpec

namespace JapanTaxLaw.FracVal3a988688da

example : applyFraction 0 = 0 := zero_base
example : applyFraction 80 = 10 := by decide
example : specApply 80 = applyFraction 80 := agree 80

end JapanTaxLaw.FracVal3a988688da
