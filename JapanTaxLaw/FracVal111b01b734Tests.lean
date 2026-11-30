import JapanTaxLaw.FracVal111b01b734Spec

namespace JapanTaxLaw.FracVal111b01b734

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 45 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal111b01b734
