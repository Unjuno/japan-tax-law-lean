import JapanTaxLaw.FracVal875e495436Spec

namespace JapanTaxLaw.FracVal875e495436

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal875e495436
