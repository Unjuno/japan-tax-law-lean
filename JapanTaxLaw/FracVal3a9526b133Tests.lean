import JapanTaxLaw.FracVal3a9526b133Spec

namespace JapanTaxLaw.FracVal3a9526b133

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 60 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal3a9526b133
