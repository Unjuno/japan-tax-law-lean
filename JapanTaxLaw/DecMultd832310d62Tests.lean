import JapanTaxLaw.DecMultd832310d62Spec

namespace JapanTaxLaw.DecMultd832310d62

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultd832310d62
