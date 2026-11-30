import JapanTaxLaw.DecMult2d4a28b3ebSpec

namespace JapanTaxLaw.DecMult2d4a28b3eb

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult2d4a28b3eb
