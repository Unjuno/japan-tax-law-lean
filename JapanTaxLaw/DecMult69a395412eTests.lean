import JapanTaxLaw.DecMult69a395412eSpec

namespace JapanTaxLaw.DecMult69a395412e

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 12 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult69a395412e
