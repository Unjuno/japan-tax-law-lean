import JapanTaxLaw.FracVal532f68fd2bSpec

namespace JapanTaxLaw.FracVal532f68fd2b

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal532f68fd2b
