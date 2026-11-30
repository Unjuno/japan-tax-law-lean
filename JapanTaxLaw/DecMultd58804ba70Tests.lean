import JapanTaxLaw.DecMultd58804ba70Spec

namespace JapanTaxLaw.DecMultd58804ba70

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultd58804ba70
