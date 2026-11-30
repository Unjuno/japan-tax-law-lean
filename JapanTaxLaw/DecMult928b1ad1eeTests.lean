import JapanTaxLaw.DecMult928b1ad1eeSpec

namespace JapanTaxLaw.DecMult928b1ad1ee

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult928b1ad1ee
