import JapanTaxLaw.FracValaac35aa5d4Spec

namespace JapanTaxLaw.FracValaac35aa5d4

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 946 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracValaac35aa5d4
