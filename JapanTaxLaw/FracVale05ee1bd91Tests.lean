import JapanTaxLaw.FracVale05ee1bd91Spec

namespace JapanTaxLaw.FracVale05ee1bd91

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVale05ee1bd91
