import JapanTaxLaw.FracValdf27ff5101Spec

namespace JapanTaxLaw.FracValdf27ff5101

example : applyFraction 0 = 0 := zero_base
example : applyFraction 22 = 10 := by decide
example : specApply 22 = applyFraction 22 := agree 22

end JapanTaxLaw.FracValdf27ff5101
