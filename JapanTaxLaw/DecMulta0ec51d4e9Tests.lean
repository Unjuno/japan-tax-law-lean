import JapanTaxLaw.DecMulta0ec51d4e9Spec

namespace JapanTaxLaw.DecMulta0ec51d4e9

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMulta0ec51d4e9
