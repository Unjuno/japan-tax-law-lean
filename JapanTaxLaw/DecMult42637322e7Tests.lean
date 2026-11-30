import JapanTaxLaw.DecMult42637322e7Spec

namespace JapanTaxLaw.DecMult42637322e7

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult42637322e7
