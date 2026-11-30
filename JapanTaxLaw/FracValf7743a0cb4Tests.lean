import JapanTaxLaw.FracValf7743a0cb4Spec

namespace JapanTaxLaw.FracValf7743a0cb4

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValf7743a0cb4
