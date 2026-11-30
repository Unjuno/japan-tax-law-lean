import JapanTaxLaw.FracVal21e4163e54Spec

namespace JapanTaxLaw.FracVal21e4163e54

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal21e4163e54
