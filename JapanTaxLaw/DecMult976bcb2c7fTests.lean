import JapanTaxLaw.DecMult976bcb2c7fSpec

namespace JapanTaxLaw.DecMult976bcb2c7f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult976bcb2c7f
