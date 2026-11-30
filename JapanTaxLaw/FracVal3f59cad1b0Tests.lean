import JapanTaxLaw.FracVal3f59cad1b0Spec

namespace JapanTaxLaw.FracVal3f59cad1b0

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal3f59cad1b0
