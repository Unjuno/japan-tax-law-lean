import JapanTaxLaw.DecMult741c648911Spec

namespace JapanTaxLaw.DecMult741c648911

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult741c648911
