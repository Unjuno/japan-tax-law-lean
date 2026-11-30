import JapanTaxLaw.FracValf8f0ccd8b9Spec

namespace JapanTaxLaw.FracValf8f0ccd8b9

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracValf8f0ccd8b9
