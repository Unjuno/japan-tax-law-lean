import JapanTaxLaw.DecMult95cfdb9363Spec

namespace JapanTaxLaw.DecMult95cfdb9363

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult95cfdb9363
