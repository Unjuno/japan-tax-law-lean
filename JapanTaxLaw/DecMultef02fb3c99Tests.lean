import JapanTaxLaw.DecMultef02fb3c99Spec

namespace JapanTaxLaw.DecMultef02fb3c99

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultef02fb3c99
