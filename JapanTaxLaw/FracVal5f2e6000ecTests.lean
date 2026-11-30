import JapanTaxLaw.FracVal5f2e6000ecSpec

namespace JapanTaxLaw.FracVal5f2e6000ec

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 40 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal5f2e6000ec
