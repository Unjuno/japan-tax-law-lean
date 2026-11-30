import JapanTaxLaw.FracValced8ad7d70Spec

namespace JapanTaxLaw.FracValced8ad7d70

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValced8ad7d70
