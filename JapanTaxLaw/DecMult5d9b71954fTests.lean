import JapanTaxLaw.DecMult5d9b71954fSpec

namespace JapanTaxLaw.DecMult5d9b71954f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 4 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult5d9b71954f
