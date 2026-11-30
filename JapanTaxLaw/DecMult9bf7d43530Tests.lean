import JapanTaxLaw.DecMult9bf7d43530Spec

namespace JapanTaxLaw.DecMult9bf7d43530

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult9bf7d43530
