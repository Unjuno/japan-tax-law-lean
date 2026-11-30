import JapanTaxLaw.DecMult4a5b74847bSpec

namespace JapanTaxLaw.DecMult4a5b74847b

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult4a5b74847b
