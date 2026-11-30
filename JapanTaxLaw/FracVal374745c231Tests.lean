import JapanTaxLaw.FracVal374745c231Spec

namespace JapanTaxLaw.FracVal374745c231

example : applyFraction 0 = 0 := zero_base
example : applyFraction 85 = 5 := by decide
example : specApply 85 = applyFraction 85 := agree 85

end JapanTaxLaw.FracVal374745c231
