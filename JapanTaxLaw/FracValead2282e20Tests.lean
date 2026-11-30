import JapanTaxLaw.FracValead2282e20Spec

namespace JapanTaxLaw.FracValead2282e20

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracValead2282e20
