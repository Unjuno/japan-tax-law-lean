import JapanTaxLaw.FracValb1428f1f07Spec

namespace JapanTaxLaw.FracValb1428f1f07

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValb1428f1f07
