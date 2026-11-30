import JapanTaxLaw.DecMultcd4225e8ecSpec

namespace JapanTaxLaw.DecMultcd4225e8ec

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultcd4225e8ec
