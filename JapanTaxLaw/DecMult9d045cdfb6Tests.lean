import JapanTaxLaw.DecMult9d045cdfb6Spec

namespace JapanTaxLaw.DecMult9d045cdfb6

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10000 = 105 := by decide
example : specApply 10000 = applyMultiplier 10000 := agree 10000

end JapanTaxLaw.DecMult9d045cdfb6
