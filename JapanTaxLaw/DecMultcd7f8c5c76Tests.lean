import JapanTaxLaw.DecMultcd7f8c5c76Spec

namespace JapanTaxLaw.DecMultcd7f8c5c76

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultcd7f8c5c76
