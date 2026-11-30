import JapanTaxLaw.FracValc983e57f6fSpec

namespace JapanTaxLaw.FracValc983e57f6f

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValc983e57f6f
