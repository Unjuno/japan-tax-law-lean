import JapanTaxLaw.DecMult8d6a89dbe6Spec

namespace JapanTaxLaw.DecMult8d6a89dbe6

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult8d6a89dbe6
