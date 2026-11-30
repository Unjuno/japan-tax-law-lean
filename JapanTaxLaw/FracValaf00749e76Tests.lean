import JapanTaxLaw.FracValaf00749e76Spec

namespace JapanTaxLaw.FracValaf00749e76

example : applyFraction 0 = 0 := zero_base
example : applyFraction 5 = 1 := by decide
example : specApply 5 = applyFraction 5 := agree 5

end JapanTaxLaw.FracValaf00749e76
