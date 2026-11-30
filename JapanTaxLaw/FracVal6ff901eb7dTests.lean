import JapanTaxLaw.FracVal6ff901eb7dSpec

namespace JapanTaxLaw.FracVal6ff901eb7d

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal6ff901eb7d
