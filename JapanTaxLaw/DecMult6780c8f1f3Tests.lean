import JapanTaxLaw.DecMult6780c8f1f3Spec

namespace JapanTaxLaw.DecMult6780c8f1f3

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult6780c8f1f3
