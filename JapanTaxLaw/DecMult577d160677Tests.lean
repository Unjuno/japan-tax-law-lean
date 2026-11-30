import JapanTaxLaw.DecMult577d160677Spec

namespace JapanTaxLaw.DecMult577d160677

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 4 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult577d160677
