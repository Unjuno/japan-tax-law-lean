import JapanTaxLaw.FracVal7f6b444f8fSpec

namespace JapanTaxLaw.FracVal7f6b444f8f

example : applyFraction 0 = 0 := zero_base
example : applyFraction 22 = 10 := by decide
example : specApply 22 = applyFraction 22 := agree 22

end JapanTaxLaw.FracVal7f6b444f8f
