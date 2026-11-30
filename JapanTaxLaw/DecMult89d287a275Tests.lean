import JapanTaxLaw.DecMult89d287a275Spec

namespace JapanTaxLaw.DecMult89d287a275

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult89d287a275
