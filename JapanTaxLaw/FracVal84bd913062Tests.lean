import JapanTaxLaw.FracVal84bd913062Spec

namespace JapanTaxLaw.FracVal84bd913062

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal84bd913062
