import JapanTaxLaw.DecMult051d61ee5dSpec

namespace JapanTaxLaw.DecMult051d61ee5d

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult051d61ee5d
