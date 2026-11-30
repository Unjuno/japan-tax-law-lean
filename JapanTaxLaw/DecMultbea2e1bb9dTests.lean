import JapanTaxLaw.DecMultbea2e1bb9dSpec

namespace JapanTaxLaw.DecMultbea2e1bb9d

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 3 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultbea2e1bb9d
