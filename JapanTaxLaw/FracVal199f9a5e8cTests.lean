import JapanTaxLaw.FracVal199f9a5e8cSpec

namespace JapanTaxLaw.FracVal199f9a5e8c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal199f9a5e8c
