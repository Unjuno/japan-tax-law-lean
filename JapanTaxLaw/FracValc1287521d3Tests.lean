import JapanTaxLaw.FracValc1287521d3Spec

namespace JapanTaxLaw.FracValc1287521d3

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 90 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValc1287521d3
