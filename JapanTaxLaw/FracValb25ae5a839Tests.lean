import JapanTaxLaw.FracValb25ae5a839Spec

namespace JapanTaxLaw.FracValb25ae5a839

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 1 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracValb25ae5a839
