import JapanTaxLaw.DecMult2a71118c0cSpec

namespace JapanTaxLaw.DecMult2a71118c0c

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult2a71118c0c
