import JapanTaxLaw.DecMultb772a93e09Spec

namespace JapanTaxLaw.DecMultb772a93e09

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultb772a93e09
