import JapanTaxLaw.FracVal17c6ef14cfSpec

namespace JapanTaxLaw.FracVal17c6ef14cf

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal17c6ef14cf
