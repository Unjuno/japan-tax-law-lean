import JapanTaxLaw.FracVald85cc1e85bSpec

namespace JapanTaxLaw.FracVald85cc1e85b

example : applyFraction 0 = 0 := zero_base
example : applyFraction 22 = 10 := by decide
example : specApply 22 = applyFraction 22 := agree 22

end JapanTaxLaw.FracVald85cc1e85b
