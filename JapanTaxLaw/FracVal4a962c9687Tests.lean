import JapanTaxLaw.FracVal4a962c9687Spec

namespace JapanTaxLaw.FracVal4a962c9687

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal4a962c9687
