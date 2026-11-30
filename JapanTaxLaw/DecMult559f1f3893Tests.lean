import JapanTaxLaw.DecMult559f1f3893Spec

namespace JapanTaxLaw.DecMult559f1f3893

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10000 = 105 := by decide
example : specApply 10000 = applyMultiplier 10000 := agree 10000

end JapanTaxLaw.DecMult559f1f3893
