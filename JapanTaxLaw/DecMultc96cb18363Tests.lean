import JapanTaxLaw.DecMultc96cb18363Spec

namespace JapanTaxLaw.DecMultc96cb18363

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 4 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultc96cb18363
