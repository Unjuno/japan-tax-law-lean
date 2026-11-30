import JapanTaxLaw.DecMult352ce9390bSpec

namespace JapanTaxLaw.DecMult352ce9390b

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult352ce9390b
