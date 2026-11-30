import JapanTaxLaw.FracVal663d76f069Spec

namespace JapanTaxLaw.FracVal663d76f069

example : applyFraction 0 = 0 := zero_base
example : applyFraction 5 = 1 := by decide
example : specApply 5 = applyFraction 5 := agree 5

end JapanTaxLaw.FracVal663d76f069
