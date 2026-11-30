import JapanTaxLaw.DecMultff13689487Spec

namespace JapanTaxLaw.DecMultff13689487

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultff13689487
