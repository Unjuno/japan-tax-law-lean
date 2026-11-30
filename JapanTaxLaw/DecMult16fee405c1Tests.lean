import JapanTaxLaw.DecMult16fee405c1Spec

namespace JapanTaxLaw.DecMult16fee405c1

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 7 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult16fee405c1
