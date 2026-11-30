import JapanTaxLaw.FracValeec1e29615Spec

namespace JapanTaxLaw.FracValeec1e29615

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 45 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValeec1e29615
