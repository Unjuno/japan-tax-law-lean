import JapanTaxLaw.FracValcd8a1ebe0bSpec

namespace JapanTaxLaw.FracValcd8a1ebe0b

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracValcd8a1ebe0b
