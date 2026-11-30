import JapanTaxLaw.DecMult9d7b337c37Spec

namespace JapanTaxLaw.DecMult9d7b337c37

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult9d7b337c37
