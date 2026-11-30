import JapanTaxLaw.FracVal576de00c3bSpec

namespace JapanTaxLaw.FracVal576de00c3b

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 1 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal576de00c3b
