import JapanTaxLaw.FracVald9aa23be03Spec

namespace JapanTaxLaw.FracVald9aa23be03

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 67 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVald9aa23be03
