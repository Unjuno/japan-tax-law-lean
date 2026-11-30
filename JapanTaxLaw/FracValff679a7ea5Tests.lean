import JapanTaxLaw.FracValff679a7ea5Spec

namespace JapanTaxLaw.FracValff679a7ea5

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracValff679a7ea5
