import JapanTaxLaw.FracVal066ffa80adSpec

namespace JapanTaxLaw.FracVal066ffa80ad

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal066ffa80ad
