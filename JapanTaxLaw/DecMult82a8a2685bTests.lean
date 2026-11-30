import JapanTaxLaw.DecMult82a8a2685bSpec

namespace JapanTaxLaw.DecMult82a8a2685b

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult82a8a2685b
