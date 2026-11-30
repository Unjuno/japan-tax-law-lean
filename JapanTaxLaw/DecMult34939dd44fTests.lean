import JapanTaxLaw.DecMult34939dd44fSpec

namespace JapanTaxLaw.DecMult34939dd44f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 4 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult34939dd44f
