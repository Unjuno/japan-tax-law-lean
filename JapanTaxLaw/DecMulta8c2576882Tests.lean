import JapanTaxLaw.DecMulta8c2576882Spec

namespace JapanTaxLaw.DecMulta8c2576882

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 6 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMulta8c2576882
