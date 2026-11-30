import JapanTaxLaw.DecMult1780516e82Spec

namespace JapanTaxLaw.DecMult1780516e82

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult1780516e82
