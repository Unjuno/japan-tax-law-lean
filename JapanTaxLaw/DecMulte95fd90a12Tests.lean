import JapanTaxLaw.DecMulte95fd90a12Spec

namespace JapanTaxLaw.DecMulte95fd90a12

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMulte95fd90a12
