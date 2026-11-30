import JapanTaxLaw.DecMult577fe923b1Spec

namespace JapanTaxLaw.DecMult577fe923b1

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult577fe923b1
