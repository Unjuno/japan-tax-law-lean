import JapanTaxLaw.FracVald53f60b598Spec

namespace JapanTaxLaw.FracVald53f60b598

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 30 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVald53f60b598
