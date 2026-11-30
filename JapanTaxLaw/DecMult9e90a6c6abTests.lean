import JapanTaxLaw.DecMult9e90a6c6abSpec

namespace JapanTaxLaw.DecMult9e90a6c6ab

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult9e90a6c6ab
