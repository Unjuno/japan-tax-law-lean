import JapanTaxLaw.FracValcb516bad78Spec

namespace JapanTaxLaw.FracValcb516bad78

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracValcb516bad78
