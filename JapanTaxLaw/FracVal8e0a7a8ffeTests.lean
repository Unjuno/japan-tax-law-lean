import JapanTaxLaw.FracVal8e0a7a8ffeSpec

namespace JapanTaxLaw.FracVal8e0a7a8ffe

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal8e0a7a8ffe
