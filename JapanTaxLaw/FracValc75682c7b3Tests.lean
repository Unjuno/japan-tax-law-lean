import JapanTaxLaw.FracValc75682c7b3Spec

namespace JapanTaxLaw.FracValc75682c7b3

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 892 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracValc75682c7b3
