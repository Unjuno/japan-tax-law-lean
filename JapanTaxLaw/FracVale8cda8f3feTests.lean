import JapanTaxLaw.FracVale8cda8f3feSpec

namespace JapanTaxLaw.FracVale8cda8f3fe

example : applyFraction 0 = 0 := zero_base
example : applyFraction 21 = 10 := by decide
example : specApply 21 = applyFraction 21 := agree 21

end JapanTaxLaw.FracVale8cda8f3fe
