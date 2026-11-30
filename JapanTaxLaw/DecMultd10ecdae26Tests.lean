import JapanTaxLaw.DecMultd10ecdae26Spec

namespace JapanTaxLaw.DecMultd10ecdae26

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 25 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultd10ecdae26
