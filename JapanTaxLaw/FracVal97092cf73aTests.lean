import JapanTaxLaw.FracVal97092cf73aSpec

namespace JapanTaxLaw.FracVal97092cf73a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 54 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal97092cf73a
