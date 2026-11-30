import JapanTaxLaw.FracVal53ff520ba3Spec

namespace JapanTaxLaw.FracVal53ff520ba3

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 85 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal53ff520ba3
