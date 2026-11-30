import JapanTaxLaw.FracVal1b20dc5a6aSpec

namespace JapanTaxLaw.FracVal1b20dc5a6a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal1b20dc5a6a
