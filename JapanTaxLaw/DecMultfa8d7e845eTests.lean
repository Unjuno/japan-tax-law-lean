import JapanTaxLaw.DecMultfa8d7e845eSpec

namespace JapanTaxLaw.DecMultfa8d7e845e

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 25 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultfa8d7e845e
