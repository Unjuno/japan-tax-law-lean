import JapanTaxLaw.FracVal28c3c83edeSpec

namespace JapanTaxLaw.FracVal28c3c83ede

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 9 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal28c3c83ede
