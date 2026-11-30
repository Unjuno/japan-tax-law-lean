import JapanTaxLaw.FracVal050ac35191Spec

namespace JapanTaxLaw.FracVal050ac35191

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 50 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal050ac35191
