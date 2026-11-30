import JapanTaxLaw.DecMultc277a89b50Spec

namespace JapanTaxLaw.DecMultc277a89b50

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 1000 = 285 := by decide
example : specApply 1000 = applyMultiplier 1000 := agree 1000

end JapanTaxLaw.DecMultc277a89b50
