import JapanTaxLaw.FracValeeef1164c5Spec

namespace JapanTaxLaw.FracValeeef1164c5

example : applyFraction 0 = 0 := zero_base
example : applyFraction 57 = 33 := by decide
example : specApply 57 = applyFraction 57 := agree 57

end JapanTaxLaw.FracValeeef1164c5
