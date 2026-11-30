import JapanTaxLaw.DecMult7af61541b0Spec

namespace JapanTaxLaw.DecMult7af61541b0

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult7af61541b0
