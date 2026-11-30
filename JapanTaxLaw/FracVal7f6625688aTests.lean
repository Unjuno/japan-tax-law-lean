import JapanTaxLaw.FracVal7f6625688aSpec

namespace JapanTaxLaw.FracVal7f6625688a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 85 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal7f6625688a
