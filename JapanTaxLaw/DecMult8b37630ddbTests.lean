import JapanTaxLaw.DecMult8b37630ddbSpec

namespace JapanTaxLaw.DecMult8b37630ddb

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 2 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult8b37630ddb
