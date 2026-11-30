import JapanTaxLaw.DecMult2994a71e55Spec

namespace JapanTaxLaw.DecMult2994a71e55

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult2994a71e55
