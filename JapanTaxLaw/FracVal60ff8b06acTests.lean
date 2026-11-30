import JapanTaxLaw.FracVal60ff8b06acSpec

namespace JapanTaxLaw.FracVal60ff8b06ac

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal60ff8b06ac
