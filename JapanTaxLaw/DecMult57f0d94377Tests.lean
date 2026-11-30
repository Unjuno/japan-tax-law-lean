import JapanTaxLaw.DecMult57f0d94377Spec

namespace JapanTaxLaw.DecMult57f0d94377

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult57f0d94377
