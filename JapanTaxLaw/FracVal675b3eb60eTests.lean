import JapanTaxLaw.FracVal675b3eb60eSpec

namespace JapanTaxLaw.FracVal675b3eb60e

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal675b3eb60e
