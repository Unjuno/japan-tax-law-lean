import JapanTaxLaw.FracValb93578f58dSpec

namespace JapanTaxLaw.FracValb93578f58d

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracValb93578f58d
