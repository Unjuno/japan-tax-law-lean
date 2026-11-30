import JapanTaxLaw.FracValeb0e4c2e5dSpec

namespace JapanTaxLaw.FracValeb0e4c2e5d

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValeb0e4c2e5d
