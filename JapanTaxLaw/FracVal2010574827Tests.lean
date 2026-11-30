import JapanTaxLaw.FracVal2010574827Spec

namespace JapanTaxLaw.FracVal2010574827

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal2010574827
