import JapanTaxLaw.FracVal1a289ae1d0Spec

namespace JapanTaxLaw.FracVal1a289ae1d0

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal1a289ae1d0
