import JapanTaxLaw.DecMult575433aed7Spec

namespace JapanTaxLaw.DecMult575433aed7

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult575433aed7
