import JapanTaxLaw.FracVal7be379549cSpec

namespace JapanTaxLaw.FracVal7be379549c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracVal7be379549c
