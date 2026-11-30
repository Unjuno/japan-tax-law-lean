import JapanTaxLaw.DecMultc1fa7334d0Spec

namespace JapanTaxLaw.DecMultc1fa7334d0

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultc1fa7334d0
