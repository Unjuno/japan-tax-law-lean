import JapanTaxLaw.FracVal91978fd57dSpec

namespace JapanTaxLaw.FracVal91978fd57d

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal91978fd57d
