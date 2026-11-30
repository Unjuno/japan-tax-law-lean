import JapanTaxLaw.DecMultadbf430517Spec

namespace JapanTaxLaw.DecMultadbf430517

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultadbf430517
