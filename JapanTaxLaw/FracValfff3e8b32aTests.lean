import JapanTaxLaw.FracValfff3e8b32aSpec

namespace JapanTaxLaw.FracValfff3e8b32a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 1 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracValfff3e8b32a
