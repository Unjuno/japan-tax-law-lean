import JapanTaxLaw.FracVal4a294c3739Spec

namespace JapanTaxLaw.FracVal4a294c3739

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 1 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal4a294c3739
