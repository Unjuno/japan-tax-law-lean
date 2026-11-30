import JapanTaxLaw.DecMult1cda1906edSpec

namespace JapanTaxLaw.DecMult1cda1906ed

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 7 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult1cda1906ed
