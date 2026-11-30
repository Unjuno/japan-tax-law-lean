import JapanTaxLaw.DecMult9c981e4887Spec

namespace JapanTaxLaw.DecMult9c981e4887

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult9c981e4887
