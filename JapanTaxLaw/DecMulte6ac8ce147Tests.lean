import JapanTaxLaw.DecMulte6ac8ce147Spec

namespace JapanTaxLaw.DecMulte6ac8ce147

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 7 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMulte6ac8ce147
