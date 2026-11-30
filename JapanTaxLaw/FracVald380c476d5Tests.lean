import JapanTaxLaw.FracVald380c476d5Spec

namespace JapanTaxLaw.FracVald380c476d5

example : applyFraction 0 = 0 := zero_base
example : applyFraction 22 = 10 := by decide
example : specApply 22 = applyFraction 22 := agree 22

end JapanTaxLaw.FracVald380c476d5
