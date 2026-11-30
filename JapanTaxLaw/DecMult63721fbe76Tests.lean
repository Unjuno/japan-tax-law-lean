import JapanTaxLaw.DecMult63721fbe76Spec

namespace JapanTaxLaw.DecMult63721fbe76

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult63721fbe76
