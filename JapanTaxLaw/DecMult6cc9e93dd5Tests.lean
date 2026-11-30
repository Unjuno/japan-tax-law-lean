import JapanTaxLaw.DecMult6cc9e93dd5Spec

namespace JapanTaxLaw.DecMult6cc9e93dd5

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 21 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult6cc9e93dd5
