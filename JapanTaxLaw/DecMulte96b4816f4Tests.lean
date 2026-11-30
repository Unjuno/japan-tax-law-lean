import JapanTaxLaw.DecMulte96b4816f4Spec

namespace JapanTaxLaw.DecMulte96b4816f4

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMulte96b4816f4
