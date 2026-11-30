import JapanTaxLaw.DecMult4714b860e2Spec

namespace JapanTaxLaw.DecMult4714b860e2

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 2 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult4714b860e2
