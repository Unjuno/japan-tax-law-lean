import JapanTaxLaw.DecMult1c89be176fSpec

namespace JapanTaxLaw.DecMult1c89be176f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10000 = 105 := by decide
example : specApply 10000 = applyMultiplier 10000 := agree 10000

end JapanTaxLaw.DecMult1c89be176f
