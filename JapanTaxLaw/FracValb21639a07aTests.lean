import JapanTaxLaw.FracValb21639a07aSpec

namespace JapanTaxLaw.FracValb21639a07a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracValb21639a07a
