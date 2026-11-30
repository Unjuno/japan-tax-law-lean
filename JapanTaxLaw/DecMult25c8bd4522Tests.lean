import JapanTaxLaw.DecMult25c8bd4522Spec

namespace JapanTaxLaw.DecMult25c8bd4522

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult25c8bd4522
