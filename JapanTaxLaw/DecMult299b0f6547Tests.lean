import JapanTaxLaw.DecMult299b0f6547Spec

namespace JapanTaxLaw.DecMult299b0f6547

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 2 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult299b0f6547
