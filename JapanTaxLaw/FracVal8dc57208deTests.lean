import JapanTaxLaw.FracVal8dc57208deSpec

namespace JapanTaxLaw.FracVal8dc57208de

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 6 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal8dc57208de
