import JapanTaxLaw.FracVal18028705c8Spec

namespace JapanTaxLaw.FracVal18028705c8

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 885 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal18028705c8
