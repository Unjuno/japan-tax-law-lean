import JapanTaxLaw.DecMult95076c24a8Spec

namespace JapanTaxLaw.DecMult95076c24a8

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult95076c24a8
