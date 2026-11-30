import JapanTaxLaw.DecMultc7f57abeb9Spec

namespace JapanTaxLaw.DecMultc7f57abeb9

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultc7f57abeb9
