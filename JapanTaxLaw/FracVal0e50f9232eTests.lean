import JapanTaxLaw.FracVal0e50f9232eSpec

namespace JapanTaxLaw.FracVal0e50f9232e

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 3 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal0e50f9232e
