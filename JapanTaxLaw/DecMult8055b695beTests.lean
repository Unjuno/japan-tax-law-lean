import JapanTaxLaw.DecMult8055b695beSpec

namespace JapanTaxLaw.DecMult8055b695be

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult8055b695be
