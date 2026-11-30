import JapanTaxLaw.FracVal4d733dcdf8Spec

namespace JapanTaxLaw.FracVal4d733dcdf8

example : applyFraction 0 = 0 := zero_base
example : applyFraction 17 = 10 := by decide
example : specApply 17 = applyFraction 17 := agree 17

end JapanTaxLaw.FracVal4d733dcdf8
