import JapanTaxLaw.FracValbb2c8a2ecaSpec

namespace JapanTaxLaw.FracValbb2c8a2eca

example : applyFraction 0 = 0 := zero_base
example : applyFraction 3 = 2 := by decide
example : specApply 3 = applyFraction 3 := agree 3

end JapanTaxLaw.FracValbb2c8a2eca
