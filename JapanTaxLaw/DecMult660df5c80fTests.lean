import JapanTaxLaw.DecMult660df5c80fSpec

namespace JapanTaxLaw.DecMult660df5c80f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 25 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult660df5c80f
