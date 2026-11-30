import JapanTaxLaw.FracVal2b1d2740ceSpec

namespace JapanTaxLaw.FracVal2b1d2740ce

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal2b1d2740ce
