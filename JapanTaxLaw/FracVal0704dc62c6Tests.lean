import JapanTaxLaw.FracVal0704dc62c6Spec

namespace JapanTaxLaw.FracVal0704dc62c6

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal0704dc62c6
