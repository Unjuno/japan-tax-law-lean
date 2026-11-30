import JapanTaxLaw.DecMult1f33b9a03fSpec

namespace JapanTaxLaw.DecMult1f33b9a03f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 3 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult1f33b9a03f
