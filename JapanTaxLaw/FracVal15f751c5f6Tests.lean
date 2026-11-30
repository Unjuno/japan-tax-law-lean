import JapanTaxLaw.FracVal15f751c5f6Spec

namespace JapanTaxLaw.FracVal15f751c5f6

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 108 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal15f751c5f6
