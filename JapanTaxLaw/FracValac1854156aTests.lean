import JapanTaxLaw.FracValac1854156aSpec

namespace JapanTaxLaw.FracValac1854156a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracValac1854156a
