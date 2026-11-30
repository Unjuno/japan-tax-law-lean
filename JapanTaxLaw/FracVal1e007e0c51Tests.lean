import JapanTaxLaw.FracVal1e007e0c51Spec

namespace JapanTaxLaw.FracVal1e007e0c51

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 124 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal1e007e0c51
