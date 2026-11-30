import JapanTaxLaw.DecMultf775206d97Spec

namespace JapanTaxLaw.DecMultf775206d97

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultf775206d97
