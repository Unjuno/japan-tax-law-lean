import JapanTaxLaw.DecMult68697a90b5Spec

namespace JapanTaxLaw.DecMult68697a90b5

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult68697a90b5
