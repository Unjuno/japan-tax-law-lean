import JapanTaxLaw.FracValad15037a78Spec

namespace JapanTaxLaw.FracValad15037a78

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 115 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracValad15037a78
