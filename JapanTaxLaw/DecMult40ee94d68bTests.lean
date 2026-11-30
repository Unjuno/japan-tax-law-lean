import JapanTaxLaw.DecMult40ee94d68bSpec

namespace JapanTaxLaw.DecMult40ee94d68b

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult40ee94d68b
