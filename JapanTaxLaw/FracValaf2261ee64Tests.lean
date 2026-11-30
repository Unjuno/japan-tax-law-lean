import JapanTaxLaw.FracValaf2261ee64Spec

namespace JapanTaxLaw.FracValaf2261ee64

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 50 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValaf2261ee64
