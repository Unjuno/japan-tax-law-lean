import JapanTaxLaw.FracValbba615fe5dSpec

namespace JapanTaxLaw.FracValbba615fe5d

example : applyFraction 0 = 0 := zero_base
example : applyFraction 2 = 1 := by decide
example : specApply 2 = applyFraction 2 := agree 2

end JapanTaxLaw.FracValbba615fe5d
