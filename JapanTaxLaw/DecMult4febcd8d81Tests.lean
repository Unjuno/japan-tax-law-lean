import JapanTaxLaw.DecMult4febcd8d81Spec

namespace JapanTaxLaw.DecMult4febcd8d81

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult4febcd8d81
