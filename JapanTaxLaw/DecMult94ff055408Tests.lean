import JapanTaxLaw.DecMult94ff055408Spec

namespace JapanTaxLaw.DecMult94ff055408

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult94ff055408
