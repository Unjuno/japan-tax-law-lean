import JapanTaxLaw.FracVale584671cacSpec

namespace JapanTaxLaw.FracVale584671cac

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 50 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVale584671cac
