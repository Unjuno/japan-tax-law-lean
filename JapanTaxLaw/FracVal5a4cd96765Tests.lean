import JapanTaxLaw.FracVal5a4cd96765Spec

namespace JapanTaxLaw.FracVal5a4cd96765

example : applyFraction 0 = 0 := zero_base
example : applyFraction 6 = 5 := by decide
example : specApply 6 = applyFraction 6 := agree 6

end JapanTaxLaw.FracVal5a4cd96765
