import JapanTaxLaw.DecMultae7a93f2f9Spec

namespace JapanTaxLaw.DecMultae7a93f2f9

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 1 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultae7a93f2f9
