import JapanTaxLaw.DecMult332541733eSpec

namespace JapanTaxLaw.DecMult332541733e

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 25 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult332541733e
