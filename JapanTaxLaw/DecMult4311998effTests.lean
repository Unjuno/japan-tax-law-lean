import JapanTaxLaw.DecMult4311998effSpec

namespace JapanTaxLaw.DecMult4311998eff

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 1000 = 375 := by decide
example : specApply 1000 = applyMultiplier 1000 := agree 1000

end JapanTaxLaw.DecMult4311998eff
