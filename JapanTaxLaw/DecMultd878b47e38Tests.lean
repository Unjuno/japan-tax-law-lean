import JapanTaxLaw.DecMultd878b47e38Spec

namespace JapanTaxLaw.DecMultd878b47e38

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultd878b47e38
