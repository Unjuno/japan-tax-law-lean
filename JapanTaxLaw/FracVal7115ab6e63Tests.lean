import JapanTaxLaw.FracVal7115ab6e63Spec

namespace JapanTaxLaw.FracVal7115ab6e63

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 10 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal7115ab6e63
