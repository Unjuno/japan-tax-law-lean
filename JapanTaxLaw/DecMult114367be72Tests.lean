import JapanTaxLaw.DecMult114367be72Spec

namespace JapanTaxLaw.DecMult114367be72

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult114367be72
