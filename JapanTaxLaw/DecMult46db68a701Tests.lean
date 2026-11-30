import JapanTaxLaw.DecMult46db68a701Spec

namespace JapanTaxLaw.DecMult46db68a701

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 114 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult46db68a701
