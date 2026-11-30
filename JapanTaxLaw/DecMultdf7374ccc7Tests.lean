import JapanTaxLaw.DecMultdf7374ccc7Spec

namespace JapanTaxLaw.DecMultdf7374ccc7

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultdf7374ccc7
