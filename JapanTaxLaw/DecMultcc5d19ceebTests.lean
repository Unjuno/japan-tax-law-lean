import JapanTaxLaw.DecMultcc5d19ceebSpec

namespace JapanTaxLaw.DecMultcc5d19ceeb

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultcc5d19ceeb
