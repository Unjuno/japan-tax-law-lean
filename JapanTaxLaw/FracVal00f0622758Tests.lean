import JapanTaxLaw.FracVal00f0622758Spec

namespace JapanTaxLaw.FracVal00f0622758

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal00f0622758
