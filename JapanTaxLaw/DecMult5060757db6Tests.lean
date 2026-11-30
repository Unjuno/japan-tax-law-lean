import JapanTaxLaw.DecMult5060757db6Spec

namespace JapanTaxLaw.DecMult5060757db6

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 25 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult5060757db6
