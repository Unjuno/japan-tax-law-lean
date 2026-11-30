import JapanTaxLaw.FracVala7459b5f9dSpec

namespace JapanTaxLaw.FracVala7459b5f9d

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVala7459b5f9d
