import JapanTaxLaw.FracVal3e83b7ce9bSpec

namespace JapanTaxLaw.FracVal3e83b7ce9b

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal3e83b7ce9b
