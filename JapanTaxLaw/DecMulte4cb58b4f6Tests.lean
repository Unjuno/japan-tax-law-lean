import JapanTaxLaw.DecMulte4cb58b4f6Spec

namespace JapanTaxLaw.DecMulte4cb58b4f6

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMulte4cb58b4f6
