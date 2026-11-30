import JapanTaxLaw.FracVal534efc0f89Spec

namespace JapanTaxLaw.FracVal534efc0f89

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal534efc0f89
