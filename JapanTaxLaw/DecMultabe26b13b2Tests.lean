import JapanTaxLaw.DecMultabe26b13b2Spec

namespace JapanTaxLaw.DecMultabe26b13b2

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultabe26b13b2
