import JapanTaxLaw.DecMult13909835c4Spec

namespace JapanTaxLaw.DecMult13909835c4

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult13909835c4
