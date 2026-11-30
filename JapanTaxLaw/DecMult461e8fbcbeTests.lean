import JapanTaxLaw.DecMult461e8fbcbeSpec

namespace JapanTaxLaw.DecMult461e8fbcbe

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult461e8fbcbe
