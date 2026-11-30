import JapanTaxLaw.FracValff8025ff4cSpec

namespace JapanTaxLaw.FracValff8025ff4c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 416 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracValff8025ff4c
