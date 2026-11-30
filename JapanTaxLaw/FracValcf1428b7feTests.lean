import JapanTaxLaw.FracValcf1428b7feSpec

namespace JapanTaxLaw.FracValcf1428b7fe

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValcf1428b7fe
