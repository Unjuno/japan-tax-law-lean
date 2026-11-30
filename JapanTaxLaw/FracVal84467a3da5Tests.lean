import JapanTaxLaw.FracVal84467a3da5Spec

namespace JapanTaxLaw.FracVal84467a3da5

example : applyFraction 0 = 0 := zero_base
example : applyFraction 17 = 10 := by decide
example : specApply 17 = applyFraction 17 := agree 17

end JapanTaxLaw.FracVal84467a3da5
