import JapanTaxLaw.DecMult4d99610dc3Spec

namespace JapanTaxLaw.DecMult4d99610dc3

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult4d99610dc3
