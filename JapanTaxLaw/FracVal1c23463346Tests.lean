import JapanTaxLaw.FracVal1c23463346Spec

namespace JapanTaxLaw.FracVal1c23463346

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 50 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal1c23463346
