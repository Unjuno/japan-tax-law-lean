import JapanTaxLaw.DecMult578e41b486Spec

namespace JapanTaxLaw.DecMult578e41b486

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult578e41b486
