import JapanTaxLaw.FracValffa505e0e9Spec

namespace JapanTaxLaw.FracValffa505e0e9

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValffa505e0e9
