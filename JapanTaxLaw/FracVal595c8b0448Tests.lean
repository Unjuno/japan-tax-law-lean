import JapanTaxLaw.FracVal595c8b0448Spec

namespace JapanTaxLaw.FracVal595c8b0448

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal595c8b0448
