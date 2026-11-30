import JapanTaxLaw.DecMult512ea4074eSpec

namespace JapanTaxLaw.DecMult512ea4074e

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult512ea4074e
