import JapanTaxLaw.FracVal1aa9d21e82Spec

namespace JapanTaxLaw.FracVal1aa9d21e82

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal1aa9d21e82
