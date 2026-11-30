import JapanTaxLaw.DecMult5b6a46302dSpec

namespace JapanTaxLaw.DecMult5b6a46302d

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 114 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult5b6a46302d
