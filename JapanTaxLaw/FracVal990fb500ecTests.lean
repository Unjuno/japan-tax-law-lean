import JapanTaxLaw.FracVal990fb500ecSpec

namespace JapanTaxLaw.FracVal990fb500ec

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 55 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal990fb500ec
