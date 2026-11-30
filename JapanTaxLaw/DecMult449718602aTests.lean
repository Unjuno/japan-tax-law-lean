import JapanTaxLaw.DecMult449718602aSpec

namespace JapanTaxLaw.DecMult449718602a

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult449718602a
