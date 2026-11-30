import JapanTaxLaw.FracVal3742b1e010Spec

namespace JapanTaxLaw.FracVal3742b1e010

example : applyFraction 0 = 0 := zero_base
example : applyFraction 21 = 10 := by decide
example : specApply 21 = applyFraction 21 := agree 21

end JapanTaxLaw.FracVal3742b1e010
