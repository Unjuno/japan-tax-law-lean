import JapanTaxLaw.DecMult136bb1e090Spec

namespace JapanTaxLaw.DecMult136bb1e090

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult136bb1e090
