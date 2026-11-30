import JapanTaxLaw.FracValad675643d4Spec

namespace JapanTaxLaw.FracValad675643d4

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 50 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValad675643d4
