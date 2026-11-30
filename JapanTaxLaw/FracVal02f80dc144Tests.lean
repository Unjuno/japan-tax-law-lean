import JapanTaxLaw.FracVal02f80dc144Spec

namespace JapanTaxLaw.FracVal02f80dc144

example : applyFraction 0 = 0 := zero_base
example : applyFraction 17 = 10 := by decide
example : specApply 17 = applyFraction 17 := agree 17

end JapanTaxLaw.FracVal02f80dc144
