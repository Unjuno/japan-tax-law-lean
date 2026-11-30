import JapanTaxLaw.FracVala6698170d5Spec

namespace JapanTaxLaw.FracVala6698170d5

example : applyFraction 0 = 0 := zero_base
example : applyFraction 12 = 10 := by decide
example : specApply 12 = applyFraction 12 := agree 12

end JapanTaxLaw.FracVala6698170d5
