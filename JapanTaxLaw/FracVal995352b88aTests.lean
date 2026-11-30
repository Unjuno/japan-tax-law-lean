import JapanTaxLaw.FracVal995352b88aSpec

namespace JapanTaxLaw.FracVal995352b88a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 67 = 23 := by decide
example : specApply 67 = applyFraction 67 := agree 67

end JapanTaxLaw.FracVal995352b88a
