import JapanTaxLaw.DecMultfaf2a14c7eSpec

namespace JapanTaxLaw.DecMultfaf2a14c7e

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultfaf2a14c7e
