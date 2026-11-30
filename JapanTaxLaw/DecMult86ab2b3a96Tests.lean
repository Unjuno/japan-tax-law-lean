import JapanTaxLaw.DecMult86ab2b3a96Spec

namespace JapanTaxLaw.DecMult86ab2b3a96

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult86ab2b3a96
