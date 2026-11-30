import JapanTaxLaw.DecMultaf8a1aaeaeSpec

namespace JapanTaxLaw.DecMultaf8a1aaeae

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultaf8a1aaeae
