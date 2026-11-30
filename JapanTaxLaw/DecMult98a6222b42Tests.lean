import JapanTaxLaw.DecMult98a6222b42Spec

namespace JapanTaxLaw.DecMult98a6222b42

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult98a6222b42
