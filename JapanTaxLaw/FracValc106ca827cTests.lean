import JapanTaxLaw.FracValc106ca827cSpec

namespace JapanTaxLaw.FracValc106ca827c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValc106ca827c
