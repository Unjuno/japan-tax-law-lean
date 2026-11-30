import JapanTaxLaw.FracVal72606a3d50Spec

namespace JapanTaxLaw.FracVal72606a3d50

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal72606a3d50
