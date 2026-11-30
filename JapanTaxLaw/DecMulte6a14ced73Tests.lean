import JapanTaxLaw.DecMulte6a14ced73Spec

namespace JapanTaxLaw.DecMulte6a14ced73

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMulte6a14ced73
