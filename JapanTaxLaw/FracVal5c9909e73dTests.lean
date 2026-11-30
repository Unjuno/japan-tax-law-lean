import JapanTaxLaw.FracVal5c9909e73dSpec

namespace JapanTaxLaw.FracVal5c9909e73d

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal5c9909e73d
