import JapanTaxLaw.FracVal0446fd22b1Spec

namespace JapanTaxLaw.FracVal0446fd22b1

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 108 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal0446fd22b1
