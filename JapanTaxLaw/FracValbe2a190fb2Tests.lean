import JapanTaxLaw.FracValbe2a190fb2Spec

namespace JapanTaxLaw.FracValbe2a190fb2

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValbe2a190fb2
