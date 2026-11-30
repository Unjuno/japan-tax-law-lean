import JapanTaxLaw.FracVal49c37e81c2Spec

namespace JapanTaxLaw.FracVal49c37e81c2

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal49c37e81c2
