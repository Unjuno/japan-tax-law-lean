import JapanTaxLaw.FracVal72f4ceffd3Spec

namespace JapanTaxLaw.FracVal72f4ceffd3

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal72f4ceffd3
