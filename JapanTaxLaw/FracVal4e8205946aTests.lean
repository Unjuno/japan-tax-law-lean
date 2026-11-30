import JapanTaxLaw.FracVal4e8205946aSpec

namespace JapanTaxLaw.FracVal4e8205946a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 9 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal4e8205946a
