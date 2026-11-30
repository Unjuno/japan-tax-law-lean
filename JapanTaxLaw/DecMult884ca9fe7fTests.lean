import JapanTaxLaw.DecMult884ca9fe7fSpec

namespace JapanTaxLaw.DecMult884ca9fe7f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult884ca9fe7f
