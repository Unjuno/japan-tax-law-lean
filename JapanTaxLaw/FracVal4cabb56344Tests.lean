import JapanTaxLaw.FracVal4cabb56344Spec

namespace JapanTaxLaw.FracVal4cabb56344

example : applyFraction 0 = 0 := zero_base
example : applyFraction 17 = 10 := by decide
example : specApply 17 = applyFraction 17 := agree 17

end JapanTaxLaw.FracVal4cabb56344
