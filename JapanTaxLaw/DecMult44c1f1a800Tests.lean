import JapanTaxLaw.DecMult44c1f1a800Spec

namespace JapanTaxLaw.DecMult44c1f1a800

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 21 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult44c1f1a800
