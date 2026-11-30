import JapanTaxLaw.DecMult24e0f8ebcdSpec

namespace JapanTaxLaw.DecMult24e0f8ebcd

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult24e0f8ebcd
