import JapanTaxLaw.DecMult3e6ff5e88fSpec

namespace JapanTaxLaw.DecMult3e6ff5e88f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult3e6ff5e88f
