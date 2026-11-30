import JapanTaxLaw.FracValcae104e2ffSpec

namespace JapanTaxLaw.FracValcae104e2ff

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracValcae104e2ff
