import JapanTaxLaw.DecMulte159ec6750Spec

namespace JapanTaxLaw.DecMulte159ec6750

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 21 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMulte159ec6750
