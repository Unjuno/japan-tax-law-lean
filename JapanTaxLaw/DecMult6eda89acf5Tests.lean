import JapanTaxLaw.DecMult6eda89acf5Spec

namespace JapanTaxLaw.DecMult6eda89acf5

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 7 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult6eda89acf5
