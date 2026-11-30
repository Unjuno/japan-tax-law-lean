import JapanTaxLaw.DecMultf4095771a0Spec

namespace JapanTaxLaw.DecMultf4095771a0

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultf4095771a0
