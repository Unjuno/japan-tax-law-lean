import JapanTaxLaw.FracVala78098ff1fSpec

namespace JapanTaxLaw.FracVala78098ff1f

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 348 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVala78098ff1f
