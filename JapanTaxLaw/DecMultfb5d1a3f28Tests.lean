import JapanTaxLaw.DecMultfb5d1a3f28Spec

namespace JapanTaxLaw.DecMultfb5d1a3f28

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultfb5d1a3f28
