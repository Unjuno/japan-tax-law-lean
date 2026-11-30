import JapanTaxLaw.DecMult96ea52d8deSpec

namespace JapanTaxLaw.DecMult96ea52d8de

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult96ea52d8de
