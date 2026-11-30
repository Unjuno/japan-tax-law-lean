import JapanTaxLaw.FracVal40be86c639Spec

namespace JapanTaxLaw.FracVal40be86c639

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal40be86c639
