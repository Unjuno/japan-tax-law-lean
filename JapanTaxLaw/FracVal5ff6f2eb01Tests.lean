import JapanTaxLaw.FracVal5ff6f2eb01Spec

namespace JapanTaxLaw.FracVal5ff6f2eb01

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 1 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal5ff6f2eb01
