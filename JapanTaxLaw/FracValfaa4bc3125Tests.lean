import JapanTaxLaw.FracValfaa4bc3125Spec

namespace JapanTaxLaw.FracValfaa4bc3125

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 5 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValfaa4bc3125
