import JapanTaxLaw.FracVale68d1257adSpec

namespace JapanTaxLaw.FracVale68d1257ad

example : applyFraction 0 = 0 := zero_base
example : applyFraction 22 = 10 := by decide
example : specApply 22 = applyFraction 22 := agree 22

end JapanTaxLaw.FracVale68d1257ad
