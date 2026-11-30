import JapanTaxLaw.FracVal718bfb21ffSpec

namespace JapanTaxLaw.FracVal718bfb21ff

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 80 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal718bfb21ff
