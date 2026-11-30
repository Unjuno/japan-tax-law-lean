import JapanTaxLaw.FracValc9c27ee5a4Spec

namespace JapanTaxLaw.FracValc9c27ee5a4

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 100 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValc9c27ee5a4
