import JapanTaxLaw.DecMult51f5a7cd38Spec

namespace JapanTaxLaw.DecMult51f5a7cd38

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 30 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult51f5a7cd38
