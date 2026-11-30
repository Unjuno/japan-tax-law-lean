import JapanTaxLaw.FracVal913e3e0e86Spec

namespace JapanTaxLaw.FracVal913e3e0e86

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 60 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal913e3e0e86
