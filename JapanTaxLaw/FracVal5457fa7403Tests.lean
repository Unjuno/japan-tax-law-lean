import JapanTaxLaw.FracVal5457fa7403Spec

namespace JapanTaxLaw.FracVal5457fa7403

example : applyFraction 0 = 0 := zero_base
example : applyFraction 12 = 10 := by decide
example : specApply 12 = applyFraction 12 := agree 12

end JapanTaxLaw.FracVal5457fa7403
