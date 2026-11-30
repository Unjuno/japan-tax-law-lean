import JapanTaxLaw.FracValc9a798ae13Spec

namespace JapanTaxLaw.FracValc9a798ae13

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 9 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracValc9a798ae13
