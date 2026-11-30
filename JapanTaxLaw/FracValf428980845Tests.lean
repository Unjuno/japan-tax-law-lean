import JapanTaxLaw.FracValf428980845Spec

namespace JapanTaxLaw.FracValf428980845

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracValf428980845
