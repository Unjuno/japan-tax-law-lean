import JapanTaxLaw.DecMult86d578414fSpec

namespace JapanTaxLaw.DecMult86d578414f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult86d578414f
