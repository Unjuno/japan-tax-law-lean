import JapanTaxLaw.FracVale2a3309f03Spec

namespace JapanTaxLaw.FracVale2a3309f03

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 892 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVale2a3309f03
