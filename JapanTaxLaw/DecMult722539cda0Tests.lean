import JapanTaxLaw.DecMult722539cda0Spec

namespace JapanTaxLaw.DecMult722539cda0

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult722539cda0
