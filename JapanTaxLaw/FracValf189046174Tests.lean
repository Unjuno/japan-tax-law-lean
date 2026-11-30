import JapanTaxLaw.FracValf189046174Spec

namespace JapanTaxLaw.FracValf189046174

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 40 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValf189046174
