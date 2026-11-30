import JapanTaxLaw.FracVal9eb23839acSpec

namespace JapanTaxLaw.FracVal9eb23839ac

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 60 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal9eb23839ac
