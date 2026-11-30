import JapanTaxLaw.DecMult19dd8589d9Spec

namespace JapanTaxLaw.DecMult19dd8589d9

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult19dd8589d9
