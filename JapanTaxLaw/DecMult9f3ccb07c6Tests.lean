import JapanTaxLaw.DecMult9f3ccb07c6Spec

namespace JapanTaxLaw.DecMult9f3ccb07c6

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult9f3ccb07c6
