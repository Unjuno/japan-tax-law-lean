import JapanTaxLaw.DecMultafc8445e0eSpec

namespace JapanTaxLaw.DecMultafc8445e0e

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultafc8445e0e
