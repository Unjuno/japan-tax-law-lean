import JapanTaxLaw.DecMult7039a8e765Spec

namespace JapanTaxLaw.DecMult7039a8e765

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult7039a8e765
