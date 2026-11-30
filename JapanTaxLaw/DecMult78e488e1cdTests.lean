import JapanTaxLaw.DecMult78e488e1cdSpec

namespace JapanTaxLaw.DecMult78e488e1cd

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 1 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult78e488e1cd
