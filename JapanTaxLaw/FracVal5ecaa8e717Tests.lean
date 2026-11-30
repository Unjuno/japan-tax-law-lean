import JapanTaxLaw.FracVal5ecaa8e717Spec

namespace JapanTaxLaw.FracVal5ecaa8e717

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal5ecaa8e717
