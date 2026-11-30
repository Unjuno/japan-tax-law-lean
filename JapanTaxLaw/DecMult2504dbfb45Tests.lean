import JapanTaxLaw.DecMult2504dbfb45Spec

namespace JapanTaxLaw.DecMult2504dbfb45

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult2504dbfb45
