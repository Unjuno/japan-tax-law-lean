import JapanTaxLaw.DecMult1d25ca73b9Spec

namespace JapanTaxLaw.DecMult1d25ca73b9

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult1d25ca73b9
