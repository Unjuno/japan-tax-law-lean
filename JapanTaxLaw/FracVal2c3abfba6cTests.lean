import JapanTaxLaw.FracVal2c3abfba6cSpec

namespace JapanTaxLaw.FracVal2c3abfba6c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal2c3abfba6c
