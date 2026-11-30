import JapanTaxLaw.DecMult59b1ba72abSpec

namespace JapanTaxLaw.DecMult59b1ba72ab

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult59b1ba72ab
