import JapanTaxLaw.FracVal98d4419da8Spec

namespace JapanTaxLaw.FracVal98d4419da8

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal98d4419da8
