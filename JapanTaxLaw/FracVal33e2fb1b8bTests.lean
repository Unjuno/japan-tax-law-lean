import JapanTaxLaw.FracVal33e2fb1b8bSpec

namespace JapanTaxLaw.FracVal33e2fb1b8b

example : applyFraction 0 = 0 := zero_base
example : applyFraction 3 = 1 := by decide
example : specApply 3 = applyFraction 3 := agree 3

end JapanTaxLaw.FracVal33e2fb1b8b
