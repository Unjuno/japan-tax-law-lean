import JapanTaxLaw.DecMult76e37c8e02Spec

namespace JapanTaxLaw.DecMult76e37c8e02

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult76e37c8e02
