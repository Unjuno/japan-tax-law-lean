import JapanTaxLaw.DecMult7e2f61ad49Spec

namespace JapanTaxLaw.DecMult7e2f61ad49

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult7e2f61ad49
