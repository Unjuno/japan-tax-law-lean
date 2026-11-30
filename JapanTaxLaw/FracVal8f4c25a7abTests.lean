import JapanTaxLaw.FracVal8f4c25a7abSpec

namespace JapanTaxLaw.FracVal8f4c25a7ab

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal8f4c25a7ab
