import JapanTaxLaw.DecMulta46a0a6abbSpec

namespace JapanTaxLaw.DecMulta46a0a6abb

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMulta46a0a6abb
