import JapanTaxLaw.DecMultda4e5af12cSpec

namespace JapanTaxLaw.DecMultda4e5af12c

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultda4e5af12c
