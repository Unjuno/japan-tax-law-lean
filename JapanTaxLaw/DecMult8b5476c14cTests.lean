import JapanTaxLaw.DecMult8b5476c14cSpec

namespace JapanTaxLaw.DecMult8b5476c14c

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult8b5476c14c
