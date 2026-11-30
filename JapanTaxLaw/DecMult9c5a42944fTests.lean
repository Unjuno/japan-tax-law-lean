import JapanTaxLaw.DecMult9c5a42944fSpec

namespace JapanTaxLaw.DecMult9c5a42944f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 135 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult9c5a42944f
