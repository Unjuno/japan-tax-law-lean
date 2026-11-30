import JapanTaxLaw.FracVal1f9a405322Spec

namespace JapanTaxLaw.FracVal1f9a405322

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 67 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal1f9a405322
