import JapanTaxLaw.DecMult87cf983b8fSpec

namespace JapanTaxLaw.DecMult87cf983b8f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult87cf983b8f
