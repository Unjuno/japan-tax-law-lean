import JapanTaxLaw.FracVal53a5c77761Spec

namespace JapanTaxLaw.FracVal53a5c77761

example : applyFraction 0 = 0 := zero_base
example : applyFraction 22 = 10 := by decide
example : specApply 22 = applyFraction 22 := agree 22

end JapanTaxLaw.FracVal53a5c77761
