import JapanTaxLaw.FracVal4d941288c6Spec

namespace JapanTaxLaw.FracVal4d941288c6

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal4d941288c6
