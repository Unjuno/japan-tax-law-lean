import JapanTaxLaw.FracValf270364b5eSpec

namespace JapanTaxLaw.FracValf270364b5e

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValf270364b5e
