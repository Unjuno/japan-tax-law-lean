import JapanTaxLaw.FracVala17fef04afSpec

namespace JapanTaxLaw.FracVala17fef04af

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 6 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVala17fef04af
