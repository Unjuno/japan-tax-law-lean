import JapanTaxLaw.FracVal099b9a4381Spec

namespace JapanTaxLaw.FracVal099b9a4381

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal099b9a4381
