import JapanTaxLaw.FracValda3231686eSpec

namespace JapanTaxLaw.FracValda3231686e

example : applyFraction 0 = 0 := zero_base
example : applyFraction 21 = 10 := by decide
example : specApply 21 = applyFraction 21 := agree 21

end JapanTaxLaw.FracValda3231686e
