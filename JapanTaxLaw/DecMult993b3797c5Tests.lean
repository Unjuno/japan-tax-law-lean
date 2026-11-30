import JapanTaxLaw.DecMult993b3797c5Spec

namespace JapanTaxLaw.DecMult993b3797c5

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult993b3797c5
