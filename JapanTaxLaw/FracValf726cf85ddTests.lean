import JapanTaxLaw.FracValf726cf85ddSpec

namespace JapanTaxLaw.FracValf726cf85dd

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 50 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracValf726cf85dd
