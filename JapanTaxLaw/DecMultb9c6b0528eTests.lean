import JapanTaxLaw.DecMultb9c6b0528eSpec

namespace JapanTaxLaw.DecMultb9c6b0528e

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultb9c6b0528e
