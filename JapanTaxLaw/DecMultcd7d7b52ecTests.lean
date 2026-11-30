import JapanTaxLaw.DecMultcd7d7b52ecSpec

namespace JapanTaxLaw.DecMultcd7d7b52ec

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultcd7d7b52ec
