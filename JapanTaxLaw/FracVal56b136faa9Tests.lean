import JapanTaxLaw.FracVal56b136faa9Spec

namespace JapanTaxLaw.FracVal56b136faa9

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 45 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal56b136faa9
