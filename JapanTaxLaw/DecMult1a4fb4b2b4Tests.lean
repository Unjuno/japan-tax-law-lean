import JapanTaxLaw.DecMult1a4fb4b2b4Spec

namespace JapanTaxLaw.DecMult1a4fb4b2b4

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult1a4fb4b2b4
