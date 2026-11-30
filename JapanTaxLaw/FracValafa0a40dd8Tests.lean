import JapanTaxLaw.FracValafa0a40dd8Spec

namespace JapanTaxLaw.FracValafa0a40dd8

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracValafa0a40dd8
