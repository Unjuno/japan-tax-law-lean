import JapanTaxLaw.FracVal68e176fd4aSpec

namespace JapanTaxLaw.FracVal68e176fd4a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 58 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal68e176fd4a
