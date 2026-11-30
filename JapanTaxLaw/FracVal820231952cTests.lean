import JapanTaxLaw.FracVal820231952cSpec

namespace JapanTaxLaw.FracVal820231952c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 5 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal820231952c
