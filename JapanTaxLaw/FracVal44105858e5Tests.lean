import JapanTaxLaw.FracVal44105858e5Spec

namespace JapanTaxLaw.FracVal44105858e5

example : applyFraction 0 = 0 := zero_base
example : applyFraction 12 = 10 := by decide
example : specApply 12 = applyFraction 12 := agree 12

end JapanTaxLaw.FracVal44105858e5
