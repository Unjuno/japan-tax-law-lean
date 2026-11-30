import JapanTaxLaw.FracValb52c7abbafSpec

namespace JapanTaxLaw.FracValb52c7abbaf

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracValb52c7abbaf
