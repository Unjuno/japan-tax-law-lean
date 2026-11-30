import JapanTaxLaw.FracVala58da5680eSpec

namespace JapanTaxLaw.FracVala58da5680e

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 9 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVala58da5680e
