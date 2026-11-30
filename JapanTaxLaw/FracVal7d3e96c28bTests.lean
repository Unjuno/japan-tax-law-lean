import JapanTaxLaw.FracVal7d3e96c28bSpec

namespace JapanTaxLaw.FracVal7d3e96c28b

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 876 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal7d3e96c28b
