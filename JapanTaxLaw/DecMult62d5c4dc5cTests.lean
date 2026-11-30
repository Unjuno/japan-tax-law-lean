import JapanTaxLaw.DecMult62d5c4dc5cSpec

namespace JapanTaxLaw.DecMult62d5c4dc5c

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult62d5c4dc5c
