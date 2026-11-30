import JapanTaxLaw.DecMult3388e882d6Spec

namespace JapanTaxLaw.DecMult3388e882d6

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 21 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult3388e882d6
