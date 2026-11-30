import JapanTaxLaw.FracVal6e70adec90Spec

namespace JapanTaxLaw.FracVal6e70adec90

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal6e70adec90
