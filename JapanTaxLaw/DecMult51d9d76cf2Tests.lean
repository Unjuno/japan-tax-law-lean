import JapanTaxLaw.DecMult51d9d76cf2Spec

namespace JapanTaxLaw.DecMult51d9d76cf2

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 6 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult51d9d76cf2
