import JapanTaxLaw.FracVal3ae65a7d2aSpec

namespace JapanTaxLaw.FracVal3ae65a7d2a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal3ae65a7d2a
