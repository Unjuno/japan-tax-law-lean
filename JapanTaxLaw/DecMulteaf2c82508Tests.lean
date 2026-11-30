import JapanTaxLaw.DecMulteaf2c82508Spec

namespace JapanTaxLaw.DecMulteaf2c82508

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMulteaf2c82508
