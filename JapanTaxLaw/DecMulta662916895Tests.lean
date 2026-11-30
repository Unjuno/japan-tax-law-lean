import JapanTaxLaw.DecMulta662916895Spec

namespace JapanTaxLaw.DecMulta662916895

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMulta662916895
