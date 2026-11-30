import JapanTaxLaw.FracVal0a42f24cbeSpec

namespace JapanTaxLaw.FracVal0a42f24cbe

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal0a42f24cbe
