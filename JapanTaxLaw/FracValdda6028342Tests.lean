import JapanTaxLaw.FracValdda6028342Spec

namespace JapanTaxLaw.FracValdda6028342

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 124 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracValdda6028342
