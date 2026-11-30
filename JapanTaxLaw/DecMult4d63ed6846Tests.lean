import JapanTaxLaw.DecMult4d63ed6846Spec

namespace JapanTaxLaw.DecMult4d63ed6846

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 4 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult4d63ed6846
