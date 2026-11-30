import JapanTaxLaw.FracValbfab1129deSpec

namespace JapanTaxLaw.FracValbfab1129de

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 115 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracValbfab1129de
