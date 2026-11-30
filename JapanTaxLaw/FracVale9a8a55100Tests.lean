import JapanTaxLaw.FracVale9a8a55100Spec

namespace JapanTaxLaw.FracVale9a8a55100

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVale9a8a55100
