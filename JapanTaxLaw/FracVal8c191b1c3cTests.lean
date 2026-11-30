import JapanTaxLaw.FracVal8c191b1c3cSpec

namespace JapanTaxLaw.FracVal8c191b1c3c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal8c191b1c3c
