import JapanTaxLaw.DecMult39962c9f78Spec

namespace JapanTaxLaw.DecMult39962c9f78

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult39962c9f78
