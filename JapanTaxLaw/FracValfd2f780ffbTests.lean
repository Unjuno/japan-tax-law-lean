import JapanTaxLaw.FracValfd2f780ffbSpec

namespace JapanTaxLaw.FracValfd2f780ffb

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 108 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracValfd2f780ffb
