import JapanTaxLaw.DecMultc961763d62Spec

namespace JapanTaxLaw.DecMultc961763d62

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 1000 = 375 := by decide
example : specApply 1000 = applyMultiplier 1000 := agree 1000

end JapanTaxLaw.DecMultc961763d62
