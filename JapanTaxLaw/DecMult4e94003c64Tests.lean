import JapanTaxLaw.DecMult4e94003c64Spec

namespace JapanTaxLaw.DecMult4e94003c64

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult4e94003c64
