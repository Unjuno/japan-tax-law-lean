import JapanTaxLaw.DecMult8e8affda7bSpec

namespace JapanTaxLaw.DecMult8e8affda7b

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 21 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult8e8affda7b
