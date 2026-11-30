import JapanTaxLaw.FracVal880f99c56eSpec

namespace JapanTaxLaw.FracVal880f99c56e

example : applyFraction 0 = 0 := zero_base
example : applyFraction 17 = 10 := by decide
example : specApply 17 = applyFraction 17 := agree 17

end JapanTaxLaw.FracVal880f99c56e
