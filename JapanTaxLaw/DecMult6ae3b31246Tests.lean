import JapanTaxLaw.DecMult6ae3b31246Spec

namespace JapanTaxLaw.DecMult6ae3b31246

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult6ae3b31246
