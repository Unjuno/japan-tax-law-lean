import JapanTaxLaw.DecMult120c1ba636Spec

namespace JapanTaxLaw.DecMult120c1ba636

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 25 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult120c1ba636
