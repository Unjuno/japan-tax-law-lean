import JapanTaxLaw.FracVala3d75b0969Spec

namespace JapanTaxLaw.FracVala3d75b0969

example : applyFraction 0 = 0 := zero_base
example : applyFraction 22 = 10 := by decide
example : specApply 22 = applyFraction 22 := agree 22

end JapanTaxLaw.FracVala3d75b0969
