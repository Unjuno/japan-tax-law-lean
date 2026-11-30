import JapanTaxLaw.DecMult40c6ad814bSpec

namespace JapanTaxLaw.DecMult40c6ad814b

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult40c6ad814b
