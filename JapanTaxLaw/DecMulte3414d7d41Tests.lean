import JapanTaxLaw.DecMulte3414d7d41Spec

namespace JapanTaxLaw.DecMulte3414d7d41

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 25 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMulte3414d7d41
