import JapanTaxLaw.FracVal229fe931feSpec

namespace JapanTaxLaw.FracVal229fe931fe

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 62 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal229fe931fe
