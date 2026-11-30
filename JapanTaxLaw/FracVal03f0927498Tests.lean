import JapanTaxLaw.FracVal03f0927498Spec

namespace JapanTaxLaw.FracVal03f0927498

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 876 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal03f0927498
