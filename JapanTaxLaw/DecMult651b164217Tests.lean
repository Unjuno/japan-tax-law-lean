import JapanTaxLaw.DecMult651b164217Spec

namespace JapanTaxLaw.DecMult651b164217

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult651b164217
