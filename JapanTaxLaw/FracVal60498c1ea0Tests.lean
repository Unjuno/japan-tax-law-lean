import JapanTaxLaw.FracVal60498c1ea0Spec

namespace JapanTaxLaw.FracVal60498c1ea0

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 50 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal60498c1ea0
