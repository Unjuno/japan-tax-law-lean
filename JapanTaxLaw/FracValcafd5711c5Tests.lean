import JapanTaxLaw.FracValcafd5711c5Spec

namespace JapanTaxLaw.FracValcafd5711c5

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 40 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValcafd5711c5
