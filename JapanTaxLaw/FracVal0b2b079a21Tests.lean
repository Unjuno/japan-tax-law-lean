import JapanTaxLaw.FracVal0b2b079a21Spec

namespace JapanTaxLaw.FracVal0b2b079a21

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal0b2b079a21
