import JapanTaxLaw.FracVal2543cfc68eSpec

namespace JapanTaxLaw.FracVal2543cfc68e

example : applyFraction 0 = 0 := zero_base
example : applyFraction 80 = 10 := by decide
example : specApply 80 = applyFraction 80 := agree 80

end JapanTaxLaw.FracVal2543cfc68e
