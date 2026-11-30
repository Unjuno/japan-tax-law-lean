import JapanTaxLaw.FracVal36b8b2aafeSpec

namespace JapanTaxLaw.FracVal36b8b2aafe

example : applyFraction 0 = 0 := zero_base
example : applyFraction 17 = 10 := by decide
example : specApply 17 = applyFraction 17 := agree 17

end JapanTaxLaw.FracVal36b8b2aafe
