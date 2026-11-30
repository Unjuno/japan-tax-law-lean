import JapanTaxLaw.DecMult5100cf733eSpec

namespace JapanTaxLaw.DecMult5100cf733e

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult5100cf733e
