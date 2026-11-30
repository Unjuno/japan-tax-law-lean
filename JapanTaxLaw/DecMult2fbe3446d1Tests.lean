import JapanTaxLaw.DecMult2fbe3446d1Spec

namespace JapanTaxLaw.DecMult2fbe3446d1

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult2fbe3446d1
