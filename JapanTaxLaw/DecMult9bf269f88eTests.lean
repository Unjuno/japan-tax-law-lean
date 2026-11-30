import JapanTaxLaw.DecMult9bf269f88eSpec

namespace JapanTaxLaw.DecMult9bf269f88e

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 1000 = 375 := by decide
example : specApply 1000 = applyMultiplier 1000 := agree 1000

end JapanTaxLaw.DecMult9bf269f88e
