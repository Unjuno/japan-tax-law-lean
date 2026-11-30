import JapanTaxLaw.FracVal994505e923Spec

namespace JapanTaxLaw.FracVal994505e923

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal994505e923
