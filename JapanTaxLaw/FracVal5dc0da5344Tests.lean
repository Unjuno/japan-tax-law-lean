import JapanTaxLaw.FracVal5dc0da5344Spec

namespace JapanTaxLaw.FracVal5dc0da5344

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 50 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal5dc0da5344
