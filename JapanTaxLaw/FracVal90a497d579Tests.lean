import JapanTaxLaw.FracVal90a497d579Spec

namespace JapanTaxLaw.FracVal90a497d579

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal90a497d579
