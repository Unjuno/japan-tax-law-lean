import JapanTaxLaw.FracVal7d0ad9bc8fSpec

namespace JapanTaxLaw.FracVal7d0ad9bc8f

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 7 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal7d0ad9bc8f
