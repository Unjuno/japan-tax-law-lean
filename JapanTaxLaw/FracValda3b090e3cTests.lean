import JapanTaxLaw.FracValda3b090e3cSpec

namespace JapanTaxLaw.FracValda3b090e3c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValda3b090e3c
