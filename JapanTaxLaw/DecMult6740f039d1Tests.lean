import JapanTaxLaw.DecMult6740f039d1Spec

namespace JapanTaxLaw.DecMult6740f039d1

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult6740f039d1
