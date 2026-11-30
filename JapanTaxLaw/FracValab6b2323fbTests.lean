import JapanTaxLaw.FracValab6b2323fbSpec

namespace JapanTaxLaw.FracValab6b2323fb

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracValab6b2323fb
