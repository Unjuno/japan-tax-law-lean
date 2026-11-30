import JapanTaxLaw.FracVala4d63778eaSpec

namespace JapanTaxLaw.FracVala4d63778ea

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVala4d63778ea
