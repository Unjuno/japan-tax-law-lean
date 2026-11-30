import JapanTaxLaw.DecMult0a0868b177Spec

namespace JapanTaxLaw.DecMult0a0868b177

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult0a0868b177
