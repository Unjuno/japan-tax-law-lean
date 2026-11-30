import JapanTaxLaw.DecMult7c5284802cSpec

namespace JapanTaxLaw.DecMult7c5284802c

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult7c5284802c
