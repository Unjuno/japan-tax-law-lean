import JapanTaxLaw.FracVald3c029a34bSpec

namespace JapanTaxLaw.FracVald3c029a34b

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVald3c029a34b
