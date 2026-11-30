import JapanTaxLaw.DecMult57aa5d1051Spec

namespace JapanTaxLaw.DecMult57aa5d1051

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 7 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult57aa5d1051
