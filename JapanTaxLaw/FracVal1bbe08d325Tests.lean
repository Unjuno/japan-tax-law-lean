import JapanTaxLaw.FracVal1bbe08d325Spec

namespace JapanTaxLaw.FracVal1bbe08d325

example : applyFraction 0 = 0 := zero_base
example : applyFraction 67 = 23 := by decide
example : specApply 67 = applyFraction 67 := agree 67

end JapanTaxLaw.FracVal1bbe08d325
