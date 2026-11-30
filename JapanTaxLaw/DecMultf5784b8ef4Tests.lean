import JapanTaxLaw.DecMultf5784b8ef4Spec

namespace JapanTaxLaw.DecMultf5784b8ef4

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultf5784b8ef4
