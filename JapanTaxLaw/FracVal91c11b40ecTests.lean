import JapanTaxLaw.FracVal91c11b40ecSpec

namespace JapanTaxLaw.FracVal91c11b40ec

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal91c11b40ec
