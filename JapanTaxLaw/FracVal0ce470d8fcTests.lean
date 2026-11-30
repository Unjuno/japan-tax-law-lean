import JapanTaxLaw.FracVal0ce470d8fcSpec

namespace JapanTaxLaw.FracVal0ce470d8fc

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal0ce470d8fc
