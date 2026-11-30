import JapanTaxLaw.DecMult0ec732cc5fSpec

namespace JapanTaxLaw.DecMult0ec732cc5f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult0ec732cc5f
