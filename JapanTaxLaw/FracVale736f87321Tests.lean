import JapanTaxLaw.FracVale736f87321Spec

namespace JapanTaxLaw.FracVale736f87321

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 55 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVale736f87321
